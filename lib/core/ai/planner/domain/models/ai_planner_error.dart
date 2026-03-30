enum AiPlannerErrorCode {
  missingApiKey,
  unauthorized,
  timeout,
  network,
  invalidResponse,
  serviceUnavailable,
  unknown,
}

class AiPlannerException implements Exception {
  const AiPlannerException({
    required this.code,
    required this.message,
    this.statusCode,
    this.cause,
  });

  final AiPlannerErrorCode code;
  final String message;
  final int? statusCode;
  final Object? cause;

  @override
  String toString() {
    return 'AiPlannerException(code: $code, message: $message, status: $statusCode)';
  }
}
