enum WorkoutSessionSource { manual, aiRecommendation, importedHealthConnect }

class WorkoutSessionModel {
  const WorkoutSessionModel({
    required this.id,
    required this.startedAt,
    required this.sessionType,
    required this.source,
    required this.createdAt,
    required this.updatedAt,
    this.userProfileId,
    this.endedAt,
    this.notes,
    this.perceivedExertion,
  });

  final String id;
  final String? userProfileId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String sessionType;
  final String? notes;
  final int? perceivedExertion;
  final WorkoutSessionSource source;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'startedAt': startedAt.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
      'sessionType': sessionType,
      'notes': notes,
      'perceivedExertion': perceivedExertion,
      'source': source.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory WorkoutSessionModel.fromJson(Map<String, dynamic> json) {
    return WorkoutSessionModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String?,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      sessionType: json['sessionType'] as String,
      notes: json['notes'] as String?,
      perceivedExertion: json['perceivedExertion'] as int?,
      source: WorkoutSessionSource.values
          .where((item) => item.name == json['source'])
          .first,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
