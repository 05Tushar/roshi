import 'workout_set_model.dart';

class ExerciseHistoryEntryModel {
  const ExerciseHistoryEntryModel({
    required this.exerciseId,
    required this.exerciseName,
    required this.sessionId,
    required this.sessionType,
    required this.sessionStartedAt,
    required this.sessionEndedAt,
    required this.sets,
    required this.totalVolumeKg,
    required this.bestWeightKg,
  });

  final String exerciseId;
  final String exerciseName;
  final String sessionId;
  final String sessionType;
  final DateTime sessionStartedAt;
  final DateTime? sessionEndedAt;
  final List<WorkoutSetModel> sets;
  final double totalVolumeKg;
  final double? bestWeightKg;
}
