class WorkoutSetModel {
  const WorkoutSetModel({
    required this.id,
    required this.workoutExerciseId,
    required this.setIndex,
    required this.isWarmup,
    required this.createdAt,
    required this.updatedAt,
    this.reps,
    this.weightKg,
    this.durationSeconds,
    this.distanceMeters,
    this.restSeconds,
    this.rpe,
    this.completedAt,
  });

  final String id;
  final String workoutExerciseId;
  final int setIndex;
  final int? reps;
  final double? weightKg;
  final int? durationSeconds;
  final double? distanceMeters;
  final int? restSeconds;
  final double? rpe;
  final bool isWarmup;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workoutExerciseId': workoutExerciseId,
      'setIndex': setIndex,
      'reps': reps,
      'weightKg': weightKg,
      'durationSeconds': durationSeconds,
      'distanceMeters': distanceMeters,
      'restSeconds': restSeconds,
      'rpe': rpe,
      'isWarmup': isWarmup,
      'completedAt': completedAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory WorkoutSetModel.fromJson(Map<String, dynamic> json) {
    return WorkoutSetModel(
      id: json['id'] as String,
      workoutExerciseId: json['workoutExerciseId'] as String,
      setIndex: json['setIndex'] as int,
      reps: json['reps'] as int?,
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      durationSeconds: json['durationSeconds'] as int?,
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
      restSeconds: json['restSeconds'] as int?,
      rpe: (json['rpe'] as num?)?.toDouble(),
      isWarmup: json['isWarmup'] as bool,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
