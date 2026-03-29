class AiChatSessionModel {
  const AiChatSessionModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.userProfileId,
    this.contextWorkoutSessionId,
    this.archivedAt,
  });

  final String id;
  final String? userProfileId;
  final String title;
  final String? contextWorkoutSessionId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? archivedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'title': title,
      'contextWorkoutSessionId': contextWorkoutSessionId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'archivedAt': archivedAt?.toIso8601String(),
    };
  }

  factory AiChatSessionModel.fromJson(Map<String, dynamic> json) {
    return AiChatSessionModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String?,
      title: json['title'] as String,
      contextWorkoutSessionId: json['contextWorkoutSessionId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      archivedAt: json['archivedAt'] == null
          ? null
          : DateTime.parse(json['archivedAt'] as String),
    );
  }
}
