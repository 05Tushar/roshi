import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/repository_providers.dart';
import '../../../domain/models/api_key_status_metadata_model.dart';
import '../../../domain/repositories/api_key_status_repository.dart';
import '../../data/secure_ai_key_storage_service.dart';
import '../../domain/ai_provider_client.dart';
import '../models/ai_key_state.dart';
import '../../providers/ai_key_providers.dart';

class AiKeyController extends StateNotifier<AiKeyState> {
  AiKeyController({
    required AiProviderType provider,
    required AiKeyStorageService storageService,
    required ApiKeyStatusRepository statusRepository,
    required AiProviderClient aiProviderClient,
  })  : _provider = provider,
        _storageService = storageService,
        _statusRepository = statusRepository,
        _aiProviderClient = aiProviderClient,
        super(AiKeyState.initial(provider: provider));

  final AiProviderType _provider;
  final AiKeyStorageService _storageService;
  final ApiKeyStatusRepository _statusRepository;
  final AiProviderClient _aiProviderClient;

  Future<void> initialize() async {
    if (state.isInitialized) return;

    try {
      final hasKey = await _storageService.hasKey(_provider);
      final statusMetadata = await _statusRepository.getStatus(_provider);

      final mappedStatus = _resolveDisplayStatus(
        hasKey: hasKey,
        metadata: statusMetadata,
      );

      state = state.copyWith(
        isInitialized: true,
        hasKey: hasKey,
        maskedKey: await _maskedKey(),
        status: mappedStatus,
        statusMessage: _statusMessageFromMetadata(
          status: mappedStatus,
          metadata: statusMetadata,
        ),
        lastValidatedAt: statusMetadata?.lastValidatedAt,
      );
    } catch (_) {
      state = state.copyWith(
        isInitialized: true,
        hasKey: false,
        maskedKey: null,
        status: AiKeyDisplayStatus.networkError,
        statusMessage:
            'Unable to read secure key storage right now. Please try again.',
      );
    }
  }

  Future<void> saveOrReplaceKey(String rawKeyInput) async {
    final candidate = rawKeyInput.trim();
    if (candidate.isEmpty) {
      state = state.copyWith(
        status: AiKeyDisplayStatus.invalid,
        statusMessage: 'Please paste your Gemini API key first.',
      );
      return;
    }

    state = state.copyWith(
      isSaving: true,
      status: AiKeyDisplayStatus.testPending,
      statusMessage: 'Saving key securely...',
    );

    try {
      await _storageService.saveKey(provider: _provider, rawKey: candidate);
      await _statusRepository.setConfigured(
          provider: _provider, isConfigured: true);

      state = state.copyWith(
        isSaving: false,
        hasKey: true,
        maskedKey: _maskKey(candidate),
        status: AiKeyDisplayStatus.testPending,
        statusMessage: 'Key saved. Testing key...',
      );

      await testKey();
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        status: AiKeyDisplayStatus.invalid,
        statusMessage: 'Could not save key securely. Please try again.',
      );
    }
  }

  Future<void> deleteKey() async {
    if (!state.hasKey) {
      state = state.copyWith(
        status: AiKeyDisplayStatus.notSet,
        statusMessage: 'No key is currently saved.',
      );
      return;
    }

    state = state.copyWith(
      isDeleting: true,
      statusMessage: 'Deleting key...',
    );

    try {
      await _storageService.deleteKey(_provider);
      await _statusRepository.setConfigured(
          provider: _provider, isConfigured: false);

      state = state.copyWith(
        isDeleting: false,
        hasKey: false,
        maskedKey: null,
        status: AiKeyDisplayStatus.notSet,
        statusMessage: 'API key removed. Roshi still works without AI key.',
        lastValidatedAt: null,
      );
    } catch (_) {
      state = state.copyWith(
        isDeleting: false,
        status: AiKeyDisplayStatus.networkError,
        statusMessage: 'Could not delete key right now. Please try again.',
      );
    }
  }

  Future<void> testKey() async {
    String? key;
    try {
      key = await _storageService.readKey(_provider);
    } catch (_) {
      state = state.copyWith(
        isTesting: false,
        status: AiKeyDisplayStatus.networkError,
        statusMessage:
            'Unable to access secure key storage. Please try again shortly.',
      );
      return;
    }

    if (key == null || key.trim().isEmpty) {
      state = state.copyWith(
        hasKey: false,
        maskedKey: null,
        status: AiKeyDisplayStatus.notSet,
        statusMessage: 'No key set. Paste one to enable AI features.',
      );
      return;
    }

    state = state.copyWith(
      isTesting: true,
      status: AiKeyDisplayStatus.testPending,
      statusMessage: 'Testing key with Gemini API...',
    );

    try {
      final result = await _aiProviderClient.validateApiKey(key);
      final now = DateTime.now();

      switch (result.status) {
        case AiKeyValidationStatus.valid:
          await _statusRepository.markValidationSuccess(_provider);
          state = state.copyWith(
            isTesting: false,
            hasKey: true,
            maskedKey: _maskKey(key),
            status: AiKeyDisplayStatus.valid,
            statusMessage: result.message,
            lastValidatedAt: now,
          );
          break;
        case AiKeyValidationStatus.invalid:
          await _statusRepository.markValidationFailure(
            provider: _provider,
            message: '[invalid] ${result.message}',
          );
          state = state.copyWith(
            isTesting: false,
            hasKey: true,
            maskedKey: _maskKey(key),
            status: AiKeyDisplayStatus.invalid,
            statusMessage: result.message,
          );
          break;
        case AiKeyValidationStatus.networkError:
          await _statusRepository.markValidationFailure(
            provider: _provider,
            message: '[network] ${result.message}',
          );
          state = state.copyWith(
            isTesting: false,
            hasKey: true,
            maskedKey: _maskKey(key),
            status: AiKeyDisplayStatus.networkError,
            statusMessage: result.message,
          );
          break;
      }
    } catch (_) {
      state = state.copyWith(
        isTesting: false,
        hasKey: true,
        maskedKey: _maskKey(key),
        status: AiKeyDisplayStatus.networkError,
        statusMessage: 'Key test failed due to an unexpected error.',
      );
    }
  }

  AiKeyDisplayStatus _resolveDisplayStatus({
    required bool hasKey,
    required ApiKeyStatusMetadataModel? metadata,
  }) {
    if (!hasKey) {
      return AiKeyDisplayStatus.notSet;
    }

    if (metadata == null) {
      return AiKeyDisplayStatus.testPending;
    }

    final message = metadata.lastErrorMessage ?? '';
    if (message.startsWith('[network]')) {
      return AiKeyDisplayStatus.networkError;
    }

    if (message.startsWith('[invalid]')) {
      return AiKeyDisplayStatus.invalid;
    }

    if (metadata.lastValidatedAt != null) {
      final lastValidatedAt = metadata.lastValidatedAt!;
      final lastErrorAt = metadata.lastErrorAt;
      if (lastErrorAt == null || lastValidatedAt.isAfter(lastErrorAt)) {
        return AiKeyDisplayStatus.valid;
      }
    }

    return AiKeyDisplayStatus.testPending;
  }

  String _statusMessageFromMetadata({
    required AiKeyDisplayStatus status,
    required ApiKeyStatusMetadataModel? metadata,
  }) {
    switch (status) {
      case AiKeyDisplayStatus.notSet:
        return 'No key set. AI features are optional.';
      case AiKeyDisplayStatus.valid:
        return 'Key is valid and ready.';
      case AiKeyDisplayStatus.invalid:
        return _stripPrefix(metadata?.lastErrorMessage) ??
            'Key is invalid. Replace and test again.';
      case AiKeyDisplayStatus.networkError:
        return _stripPrefix(metadata?.lastErrorMessage) ??
            'Network issue while validating key.';
      case AiKeyDisplayStatus.testPending:
        return 'Key saved. Please test to verify it.';
    }
  }

  String? _stripPrefix(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    if (value.startsWith('[invalid]')) {
      return value.replaceFirst('[invalid]', '').trim();
    }

    if (value.startsWith('[network]')) {
      return value.replaceFirst('[network]', '').trim();
    }

    return value;
  }

  Future<String?> _maskedKey() async {
    final key = await _storageService.readKey(_provider);
    if (key == null || key.trim().isEmpty) {
      return null;
    }
    return _maskKey(key);
  }

  String _maskKey(String value) {
    final cleaned = value.trim();
    if (cleaned.length <= 8) {
      return '••••••••';
    }
    final prefix = cleaned.substring(0, 4);
    final suffix = cleaned.substring(cleaned.length - 4);
    return '$prefix••••••$suffix';
  }
}

final aiKeyControllerProvider =
    StateNotifierProvider<AiKeyController, AiKeyState>((ref) {
  final controller = AiKeyController(
    provider: AiProviderType.gemini,
    storageService: ref.watch(aiKeyStorageServiceProvider),
    statusRepository: ref.watch(apiKeyStatusRepositoryProvider),
    aiProviderClient: ref.watch(aiProviderClientProvider),
  );
  controller.initialize();
  return controller;
});
