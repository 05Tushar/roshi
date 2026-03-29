import '../models/api_key_status_metadata_model.dart';

abstract class ApiKeyStatusRepository {
  Future<ApiKeyStatusMetadataModel?> getStatus(AiProviderType provider);
  Future<void> upsertStatus(ApiKeyStatusMetadataModel status);
  Future<void> setConfigured({
    required AiProviderType provider,
    required bool isConfigured,
  });
  Future<void> markValidationSuccess(AiProviderType provider);
  Future<void> markValidationFailure({
    required AiProviderType provider,
    required String message,
  });
}
