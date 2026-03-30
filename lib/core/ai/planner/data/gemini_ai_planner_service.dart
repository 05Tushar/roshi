import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../domain/models/api_key_status_metadata_model.dart';
import '../../data/secure_ai_key_storage_service.dart';
import '../domain/models/ai_planner_error.dart';
import '../domain/models/planner_request.dart';
import '../domain/models/planner_workout_plan.dart';
import '../domain/services/ai_planner_service.dart';
import 'json_extraction_utils.dart';
import 'planner_response_parser.dart';

class GeminiAiPlannerService implements AiPlannerService {
  GeminiAiPlannerService({
    required AiKeyStorageService keyStorageService,
    required PlannerServiceConfig defaultConfig,
    PlannerResponseParser? responseParser,
    HttpClient? httpClient,
  })  : _keyStorageService = keyStorageService,
        _defaultConfig = defaultConfig,
        _responseParser = responseParser ?? const PlannerResponseParser(),
        _httpClient = httpClient ?? HttpClient();

  final AiKeyStorageService _keyStorageService;
  final PlannerServiceConfig _defaultConfig;
  final PlannerResponseParser _responseParser;
  final HttpClient _httpClient;

  @override
  Future<PlannerWorkoutPlan> generatePlan({
    required PlannerRequest request,
    PlannerServiceConfig? configOverride,
  }) async {
    final config = configOverride ?? _defaultConfig;
    final apiKey = await _readApiKey();
    final prompt = _buildPlannerPrompt(request);

    _log(
      config,
      'Generating plan model=${config.modelName} timeout=${config.timeout.inSeconds}s '
      'retries=${config.maxRetries} promptChars=${prompt.length}',
    );

    final raw = await _sendWithRetry(
      apiKey: apiKey,
      prompt: prompt,
      config: config,
      responseMimeType: 'application/json',
    );

    try {
      return _responseParser.parse(raw);
    } on AiPlannerException catch (error) {
      if (error.code != AiPlannerErrorCode.invalidResponse) {
        rethrow;
      }

      _log(config, 'Primary parse failed, attempting one JSON repair pass.');
      final repairedRaw = await _sendWithRetry(
        apiKey: apiKey,
        prompt: _buildRepairPrompt(raw, error.message),
        config: config.copyWith(
          maxRetries: 0,
        ),
        responseMimeType: 'application/json',
      );
      return _responseParser.parse(repairedRaw);
    }
  }

  @override
  Future<PlannerTestResult> runTestRequest({
    PlannerTestRequest? request,
    PlannerServiceConfig? configOverride,
  }) async {
    final config = configOverride ?? _defaultConfig;
    final apiKey = await _readApiKey();
    final startedAt = DateTime.now();
    final prompt = request?.prompt.trim().isNotEmpty == true
        ? request!.prompt
        : 'Return only JSON: {"status":"ok","service":"roshi_planner"}';

    try {
      final raw = await _sendWithRetry(
        apiKey: apiKey,
        prompt: prompt,
        config: config,
        responseMimeType: 'application/json',
      );
      final json = JsonExtractionUtils.extractJsonObject(raw);
      final elapsed = DateTime.now().difference(startedAt);
      if (json == null) {
        return PlannerTestResult(
          success: false,
          message: 'Request completed, but response was not valid JSON.',
          modelName: config.modelName,
          latency: elapsed,
          rawResponse: _truncate(raw, 500),
        );
      }
      return PlannerTestResult(
        success: true,
        message: 'Test request succeeded.',
        modelName: config.modelName,
        latency: elapsed,
        rawResponse: _truncate(json, 500),
      );
    } on AiPlannerException catch (error) {
      return PlannerTestResult(
        success: false,
        message: error.message,
        modelName: config.modelName,
        latency: DateTime.now().difference(startedAt),
      );
    }
  }

  Future<String> _readApiKey() async {
    final key = await _keyStorageService.readKey(AiProviderType.gemini);
    if (key == null || key.trim().isEmpty) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.missingApiKey,
        message: 'Gemini API key is not configured.',
      );
    }
    return key.trim();
  }

  Future<String> _sendWithRetry({
    required String apiKey,
    required String prompt,
    required PlannerServiceConfig config,
    required String responseMimeType,
  }) async {
    final maxAttempts = (config.maxRetries < 0 ? 0 : config.maxRetries) + 1;
    Object? lastError;

    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final response = await _callGemini(
          apiKey: apiKey,
          prompt: prompt,
          modelName: config.modelName,
          timeout: config.timeout,
          responseMimeType: responseMimeType,
        );
        return response;
      } on AiPlannerException catch (error) {
        lastError = error;
        final shouldRetry = _isRetryable(error) && attempt < maxAttempts;
        _log(
          config,
          'Attempt $attempt/$maxAttempts failed code=${error.code} retry=$shouldRetry',
        );
        if (!shouldRetry) {
          rethrow;
        }
        await Future<void>.delayed(Duration(milliseconds: 250 * attempt));
      } catch (error) {
        lastError = error;
        if (attempt >= maxAttempts) {
          throw AiPlannerException(
            code: AiPlannerErrorCode.unknown,
            message: 'Unexpected AI planner error.',
            cause: error,
          );
        }
      }
    }

    throw AiPlannerException(
      code: AiPlannerErrorCode.unknown,
      message: 'Planner request failed after retries.',
      cause: lastError,
    );
  }

  Future<String> _callGemini({
    required String apiKey,
    required String prompt,
    required String modelName,
    required Duration timeout,
    required String responseMimeType,
  }) async {
    final normalizedModel = _normalizeModelName(modelName);
    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models/$normalizedModel:generateContent',
      <String, String>{'key': apiKey},
    );

    final requestBody = <String, dynamic>{
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt}
          ],
        }
      ],
      'generationConfig': {
        'temperature': 0.2,
        'responseMimeType': responseMimeType,
      },
    };

    try {
      final request = await _httpClient.postUrl(uri).timeout(timeout);
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.write(jsonEncode(requestBody));

      final response = await request.close().timeout(timeout);
      final responseBody = await utf8.decodeStream(response).timeout(timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        final message = _extractErrorMessage(responseBody) ??
            'Gemini request failed with status ${response.statusCode}.';
        throw _mapHttpError(response.statusCode, message);
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is! Map<String, dynamic>) {
        throw const AiPlannerException(
          code: AiPlannerErrorCode.invalidResponse,
          message: 'Unexpected Gemini response format.',
        );
      }
      final text = _extractTextFromGemini(decoded);
      if (text == null || text.trim().isEmpty) {
        throw const AiPlannerException(
          code: AiPlannerErrorCode.invalidResponse,
          message: 'Gemini returned an empty response.',
        );
      }
      return text;
    } on SocketException catch (error) {
      throw AiPlannerException(
        code: AiPlannerErrorCode.network,
        message: 'Network error while reaching Gemini.',
        cause: error,
      );
    } on TimeoutException catch (error) {
      throw AiPlannerException(
        code: AiPlannerErrorCode.timeout,
        message: 'Gemini request timed out.',
        cause: error,
      );
    } on HandshakeException catch (error) {
      throw AiPlannerException(
        code: AiPlannerErrorCode.network,
        message: 'TLS handshake failed during Gemini request.',
        cause: error,
      );
    } on HttpException catch (error) {
      throw AiPlannerException(
        code: AiPlannerErrorCode.network,
        message: 'HTTP transport error while calling Gemini.',
        cause: error,
      );
    } on AiPlannerException {
      rethrow;
    } catch (error) {
      throw AiPlannerException(
        code: AiPlannerErrorCode.unknown,
        message: 'Unexpected Gemini planner error.',
        cause: error,
      );
    }
  }

  bool _isRetryable(AiPlannerException error) {
    return error.code == AiPlannerErrorCode.network ||
        error.code == AiPlannerErrorCode.timeout ||
        error.code == AiPlannerErrorCode.serviceUnavailable;
  }

  String _buildPlannerPrompt(PlannerRequest request) {
    final input = jsonEncode(request.toJson());
    return '''
You are Roshi's workout planner.
Return ONLY a valid JSON object that exactly matches this schema:
${_responseParser.validationSchemaHint()}

Rules:
- Keep plan practical for gym execution.
- Reflect readiness in intensity, duration, and exercise selection.
- Include warnings for injury risk or overreaching if needed.
- Provide concise, clear reasoning.
- confidence must be between 0.0 and 1.0.

Planner input:
$input
''';
  }

  String _buildRepairPrompt(String invalidOutput, String errorMessage) {
    return '''
Your previous response was invalid JSON for Roshi planner.
Validation error: $errorMessage

Return ONLY corrected JSON matching this schema:
${_responseParser.validationSchemaHint()}

Invalid response:
${_truncate(invalidOutput, 6000)}
''';
  }

  String _normalizeModelName(String modelName) {
    final trimmed = modelName.trim();
    if (trimmed.startsWith('models/')) {
      return trimmed.substring('models/'.length);
    }
    return trimmed;
  }

  String? _extractTextFromGemini(Map<String, dynamic> decoded) {
    final candidates = decoded['candidates'];
    if (candidates is! List<dynamic> || candidates.isEmpty) {
      return null;
    }
    final candidate = candidates.first;
    if (candidate is! Map<String, dynamic>) {
      return null;
    }
    final content = candidate['content'];
    if (content is! Map<String, dynamic>) {
      return null;
    }
    final parts = content['parts'];
    if (parts is! List<dynamic>) {
      return null;
    }
    final textChunks = parts
        .whereType<Map<String, dynamic>>()
        .map((part) => part['text'])
        .whereType<String>()
        .toList(growable: false);
    if (textChunks.isEmpty) {
      return null;
    }
    return textChunks.join('\n');
  }

  String? _extractErrorMessage(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final error = decoded['error'];
        if (error is Map<String, dynamic>) {
          final message = error['message'];
          if (message is String && message.trim().isNotEmpty) {
            return message.trim();
          }
        }
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  AiPlannerException _mapHttpError(int statusCode, String message) {
    if (statusCode == 401 || statusCode == 403) {
      return AiPlannerException(
        code: AiPlannerErrorCode.unauthorized,
        message: message,
        statusCode: statusCode,
      );
    }
    if (statusCode == 429 || statusCode >= 500) {
      return AiPlannerException(
        code: AiPlannerErrorCode.serviceUnavailable,
        message: message,
        statusCode: statusCode,
      );
    }
    return AiPlannerException(
      code: AiPlannerErrorCode.unknown,
      message: message,
      statusCode: statusCode,
    );
  }

  String _truncate(String value, int maxChars) {
    if (value.length <= maxChars) {
      return value;
    }
    return '${value.substring(0, maxChars)}...';
  }

  void _log(PlannerServiceConfig config, String message) {
    if (!config.debugLogging) {
      return;
    }
    debugPrint('[RoshiAiPlanner] $message');
  }
}
