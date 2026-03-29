class ExerciseHistorySummaryModel {
  const ExerciseHistorySummaryModel({
    required this.exerciseId,
    required this.exerciseName,
    required this.sessionsCount,
    required this.totalSets,
    required this.lastPerformedAt,
  });

  final String exerciseId;
  final String exerciseName;
  final int sessionsCount;
  final int totalSets;
  final DateTime? lastPerformedAt;
}
