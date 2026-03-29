class RecommendationHistoryModel {
  const RecommendationHistoryModel({
    required this.id,
    required this.modelName,
    required this.recommendationJson,
    required this.createdAt,
    required this.updatedAt,
    this.userProfileId,
    this.workoutSessionId,
    this.promptVersion,
    this.inputSummary,
    this.rationale,
    this.accepted,
    this.feedback,
  });

  final String id;
  final String? userProfileId;
  final String? workoutSessionId;
  final String modelName;
  final String? promptVersion;
  final String? inputSummary;
  final String recommendationJson;
  final String? rationale;
  final bool? accepted;
  final String? feedback;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'workoutSessionId': workoutSessionId,
      'modelName': modelName,
      'promptVersion': promptVersion,
      'inputSummary': inputSummary,
      'recommendationJson': recommendationJson,
      'rationale': rationale,
      'accepted': accepted,
      'feedback': feedback,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory RecommendationHistoryModel.fromJson(Map<String, dynamic> json) {
    return RecommendationHistoryModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String?,
      workoutSessionId: json['workoutSessionId'] as String?,
      modelName: json['modelName'] as String,
      promptVersion: json['promptVersion'] as String?,
      inputSummary: json['inputSummary'] as String?,
      recommendationJson: json['recommendationJson'] as String,
      rationale: json['rationale'] as String?,
      accepted: json['accepted'] as bool?,
      feedback: json['feedback'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
