enum PlannerReadinessLevel {
  unknown,
  low,
  moderate,
  high,
}

class RecentExercisePlannerSummary {
  const RecentExercisePlannerSummary({
    required this.sessionCount,
    required this.totalMinutes,
    this.latestSessionAt,
    this.latestSessionTitle,
  });

  final int sessionCount;
  final int totalMinutes;
  final DateTime? latestSessionAt;
  final String? latestSessionTitle;
}

class ActivityLoadSummary {
  const ActivityLoadSummary({
    required this.loadScore,
    required this.loadLabel,
    required this.yesterdaySteps,
    required this.latestActiveEnergyKcal,
  });

  final double loadScore;
  final String loadLabel;
  final int? yesterdaySteps;
  final double? latestActiveEnergyKcal;
}

class RestingHeartRateSummary {
  const RestingHeartRateSummary({
    required this.latestBpm,
    required this.sevenDayAverageBpm,
  });

  final double? latestBpm;
  final double? sevenDayAverageBpm;
}

class SyncFreshnessSummary {
  const SyncFreshnessSummary({
    required this.lastSyncAt,
    required this.age,
    required this.isFresh,
  });

  final DateTime? lastSyncAt;
  final Duration? age;
  final bool isFresh;
}

class ReadinessIndicator {
  const ReadinessIndicator({
    required this.score,
    required this.level,
    required this.reason,
  });

  final int score;
  final PlannerReadinessLevel level;
  final String reason;
}

class HealthPlannerSummary {
  const HealthPlannerSummary({
    required this.lastNightSleepMinutes,
    required this.sevenDayAverageSleepMinutes,
    required this.yesterdayStepCount,
    required this.recentExerciseSummary,
    required this.activityLoadSummary,
    required this.heartRateSummary,
    required this.readinessIndicator,
    required this.syncFreshness,
  });

  factory HealthPlannerSummary.empty() {
    return const HealthPlannerSummary(
      lastNightSleepMinutes: null,
      sevenDayAverageSleepMinutes: null,
      yesterdayStepCount: null,
      recentExerciseSummary: RecentExercisePlannerSummary(
        sessionCount: 0,
        totalMinutes: 0,
      ),
      activityLoadSummary: ActivityLoadSummary(
        loadScore: 0,
        loadLabel: 'Unknown',
        yesterdaySteps: null,
        latestActiveEnergyKcal: null,
      ),
      heartRateSummary: RestingHeartRateSummary(
        latestBpm: null,
        sevenDayAverageBpm: null,
      ),
      readinessIndicator: ReadinessIndicator(
        score: 0,
        level: PlannerReadinessLevel.unknown,
        reason: 'No health snapshots synced yet.',
      ),
      syncFreshness: SyncFreshnessSummary(
        lastSyncAt: null,
        age: null,
        isFresh: false,
      ),
    );
  }

  final int? lastNightSleepMinutes;
  final double? sevenDayAverageSleepMinutes;
  final int? yesterdayStepCount;
  final RecentExercisePlannerSummary recentExerciseSummary;
  final ActivityLoadSummary activityLoadSummary;
  final RestingHeartRateSummary heartRateSummary;
  final ReadinessIndicator readinessIndicator;
  final SyncFreshnessSummary syncFreshness;

  bool get hasData =>
      lastNightSleepMinutes != null ||
      yesterdayStepCount != null ||
      recentExerciseSummary.sessionCount > 0;
}
