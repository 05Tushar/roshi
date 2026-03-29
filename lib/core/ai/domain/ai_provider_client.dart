enum AiKeyValidationStatus {
  valid,
  invalid,
  networkError,
}

class AiKeyValidationResult {
  const AiKeyValidationResult({
    required this.status,
    required this.message,
  });

  final AiKeyValidationStatus status;
  final String message;
}

abstract class AiProviderClient {
  Future<AiKeyValidationResult> validateApiKey(String apiKey);
}
