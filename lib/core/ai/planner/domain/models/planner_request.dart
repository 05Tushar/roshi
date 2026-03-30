class PlannerRequest {
  const PlannerRequest({
    required this.userProfileSummary,
    required this.goalSummary,
    required this.workoutHistorySummary,
    required this.healthSummary,
    this.additionalContext,
  });

  final String userProfileSummary;
  final String goalSummary;
  final String workoutHistorySummary;
  final String healthSummary;
  final String? additionalContext;

  Map<String, dynamic> toJson() {
    return {
      'userProfileSummary': userProfileSummary,
      'goalSummary': goalSummary,
      'workoutHistorySummary': workoutHistorySummary,
      'healthSummary': healthSummary,
      'additionalContext': additionalContext,
    };
  }
}

class PlannerServiceConfig {
  const PlannerServiceConfig({
    required this.modelName,
    required this.timeout,
    required this.maxRetries,
    this.debugLogging = false,
  });

  final String modelName;
  final Duration timeout;
  final int maxRetries;
  final bool debugLogging;

  PlannerServiceConfig copyWith({
    String? modelName,
    Duration? timeout,
    int? maxRetries,
    bool? debugLogging,
  }) {
    return PlannerServiceConfig(
      modelName: modelName ?? this.modelName,
      timeout: timeout ?? this.timeout,
      maxRetries: maxRetries ?? this.maxRetries,
      debugLogging: debugLogging ?? this.debugLogging,
    );
  }
}

class PlannerTestRequest {
  const PlannerTestRequest({
    required this.prompt,
  });

  final String prompt;
}

class PlannerTestResult {
  const PlannerTestResult({
    required this.success,
    required this.message,
    required this.modelName,
    required this.latency,
    this.rawResponse,
  });

  final bool success;
  final String message;
  final String modelName;
  final Duration latency;
  final String? rawResponse;
}
