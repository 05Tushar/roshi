class TodaySnapshot {
  const TodaySnapshot({
    required this.lastWorkoutLabel,
    required this.readinessScore,
    required this.hasApiKey,
  });

  final String lastWorkoutLabel;
  final int readinessScore;
  final bool hasApiKey;
}
