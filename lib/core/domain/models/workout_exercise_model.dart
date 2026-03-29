class WorkoutExerciseModel {
  const WorkoutExerciseModel({
    required this.id,
    required this.workoutSessionId,
    required this.orderIndex,
    required this.createdAt,
    required this.updatedAt,
    this.exerciseId,
    this.exerciseNameOverride,
    this.notes,
  });

  final String id;
  final String workoutSessionId;
  final String? exerciseId;
  final String? exerciseNameOverride;
  final int orderIndex;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workoutSessionId': workoutSessionId,
      'exerciseId': exerciseId,
      'exerciseNameOverride': exerciseNameOverride,
      'orderIndex': orderIndex,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      id: json['id'] as String,
      workoutSessionId: json['workoutSessionId'] as String,
      exerciseId: json['exerciseId'] as String?,
      exerciseNameOverride: json['exerciseNameOverride'] as String?,
      orderIndex: json['orderIndex'] as int,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
