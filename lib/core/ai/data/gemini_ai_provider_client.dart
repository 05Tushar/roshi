import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../domain/ai_provider_client.dart';

class GeminiAiProviderClient implements AiProviderClient {
  GeminiAiProviderClient({HttpClient? httpClient})
      : _httpClient = httpClient ?? HttpClient();

  final HttpClient _httpClient;

  static const Duration _timeout = Duration(seconds: 10);

  @override
  Future<AiKeyValidationResult> validateApiKey(String apiKey) async {
    final sanitized = apiKey.trim();
    if (sanitized.isEmpty) {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.invalid,
        message: 'Please paste an API key first.',
      );
    }

    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models',
      <String, String>{
        'key': sanitized,
        'pageSize': '1',
      },
    );

    try {
      final request = await _httpClient.getUrl(uri).timeout(_timeout);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');

      final response = await request.close().timeout(_timeout);
      final body = await utf8.decodeStream(response).timeout(_timeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return const AiKeyValidationResult(
          status: AiKeyValidationStatus.valid,
          message: 'Key is valid and ready to use.',
        );
      }

      final parsedMessage = _extractErrorMessage(body);
      if (response.statusCode == 400 ||
          response.statusCode == 401 ||
          response.statusCode == 403) {
        return AiKeyValidationResult(
          status: AiKeyValidationStatus.invalid,
          message: parsedMessage ??
              'API key is invalid or lacks permission for Gemini API.',
        );
      }

      if (response.statusCode >= 500) {
        return const AiKeyValidationResult(
          status: AiKeyValidationStatus.networkError,
          message: 'Gemini service is temporarily unavailable. Try again.',
        );
      }

      return AiKeyValidationResult(
        status: AiKeyValidationStatus.invalid,
        message: parsedMessage ??
            'Unable to validate key (HTTP ${response.statusCode}).',
      );
    } on SocketException {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.networkError,
        message: 'Network connection failed. Check internet and try again.',
      );
    } on TimeoutException {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.networkError,
        message: 'Validation timed out. Please try again.',
      );
    } on HandshakeException {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.networkError,
        message: 'Secure connection failed. Please try again.',
      );
    } on HttpException {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.networkError,
        message: 'Network error while checking key. Please retry.',
      );
    } catch (_) {
      return const AiKeyValidationResult(
        status: AiKeyValidationStatus.invalid,
        message: 'Unexpected error while validating API key.',
      );
    }
  }

  String? _extractErrorMessage(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final error = decoded['error'];
        if (error is Map<String, dynamic>) {
          final message = error['message'];
          if (message is String && message.trim().isNotEmpty) {
            return message;
          }
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
