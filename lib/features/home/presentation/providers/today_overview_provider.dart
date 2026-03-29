import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/data/providers/repository_providers.dart';
import '../../../../core/health/providers/health_connect_providers.dart';
import '../models/today_overview_data.dart';

final todayOverviewProvider = FutureProvider<TodayOverviewData>((ref) async {
  final workoutRepository = ref.watch(workoutRepositoryProvider);
  final snapshotStore = ref.watch(healthSnapshotStoreProvider);
  final aggregationService = ref.watch(healthSummaryAggregationServiceProvider);

  final snapshots = await snapshotStore.getRecentSnapshots(
    userId: AppConstants.primaryUserId,
    limit: 14,
  );
  final healthSummary = aggregationService.aggregate(snapshots: snapshots);

  final recentWorkouts = await workoutRepository.getWorkoutHistory(limit: 1);
  final lastWorkout =
      recentWorkouts.isEmpty ? null : recentWorkouts.first.session;

  return TodayOverviewData(
    healthSummary: healthSummary,
    lastWorkoutType: lastWorkout?.sessionType,
    lastWorkoutAt: lastWorkout?.startedAt,
  );
});
