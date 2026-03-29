import '../../../../core/health/domain/models/health_planner_summary.dart';

class TodayOverviewData {
  const TodayOverviewData({
    required this.healthSummary,
    this.lastWorkoutType,
    this.lastWorkoutAt,
  });

  final HealthPlannerSummary healthSummary;
  final String? lastWorkoutType;
  final DateTime? lastWorkoutAt;
}
