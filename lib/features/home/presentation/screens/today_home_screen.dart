import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/health/domain/models/health_planner_summary.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../../../../core/ui/widgets/roshi_section_card.dart';
import '../models/today_overview_data.dart';
import '../providers/today_overview_provider.dart';

class TodayHomeScreen extends ConsumerWidget {
  const TodayHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(todayOverviewProvider);

    return RoshiScaffold(
      title: 'Roshi - Today',
      showBottomNav: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          overviewAsync.when(
            data: (overview) => _TodaySummaryCard(data: overview),
            loading: () => const RoshiSectionCard(
              title: 'Today at a glance',
              subtitle: 'Calculating health summary...',
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => RoshiSectionCard(
              title: 'Today at a glance',
              subtitle: 'Could not load summary.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Unable to compute today summary right now.'),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: () => ref.invalidate(todayOverviewProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          RoshiSectionCard(
            title: 'Quick actions',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickActionChip(
                  label: 'Log Workout',
                  onTap: () => context.go(AppRoutes.workoutLoggerPath),
                ),
                _QuickActionChip(
                  label: 'View Recommendation',
                  onTap: () => context.go(AppRoutes.recommendationDetailsPath),
                ),
                _QuickActionChip(
                  label: 'Chat with Coach',
                  onTap: () => context.go(AppRoutes.aiCoachChatPath),
                ),
                _QuickActionChip(
                  label: 'Connect Health Data',
                  onTap: () => context.go(AppRoutes.integrationsPath),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodaySummaryCard extends StatelessWidget {
  const _TodaySummaryCard({
    required this.data,
  });

  final TodayOverviewData data;

  @override
  Widget build(BuildContext context) {
    final summary = data.healthSummary;
    final lastWorkoutLabel = _buildLastWorkoutLabel(data);
    final sleepLastNight = summary.lastNightSleepMinutes == null
        ? '-'
        : '${summary.lastNightSleepMinutes} min';
    final sleepAvg = summary.sevenDayAverageSleepMinutes == null
        ? '-'
        : '${summary.sevenDayAverageSleepMinutes!.toStringAsFixed(0)} min';
    final steps = summary.yesterdayStepCount?.toString() ?? '-';
    final freshness = summary.syncFreshness.lastSyncAt == null
        ? 'Not synced'
        : _freshnessLabel(summary.syncFreshness);
    final readiness = summary.readinessIndicator;

    return RoshiSectionCard(
      title: 'Today at a glance',
      subtitle: 'Computed from local Health Connect snapshots.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('- Last workout: $lastWorkoutLabel'),
          const SizedBox(height: 6),
          Text('- Last night sleep: $sleepLastNight'),
          const SizedBox(height: 6),
          Text('- 7-day avg sleep: $sleepAvg'),
          const SizedBox(height: 6),
          Text('- Yesterday steps: $steps'),
          const SizedBox(height: 6),
          Text(
            '- Recent exercise: ${summary.recentExerciseSummary.sessionCount} sessions '
            '(${summary.recentExerciseSummary.totalMinutes} min)',
          ),
          const SizedBox(height: 6),
          Text(
            '- Activity load: ${summary.activityLoadSummary.loadLabel} '
            '(${(summary.activityLoadSummary.loadScore * 100).toStringAsFixed(0)}%)',
          ),
          const SizedBox(height: 6),
          Text(
            '- Resting HR avg: ${summary.heartRateSummary.sevenDayAverageBpm?.toStringAsFixed(1) ?? '-'} bpm',
          ),
          const SizedBox(height: 6),
          Text(
            '- Readiness: ${readiness.score} (${_readinessLabel(readiness.level)})',
          ),
          const SizedBox(height: 6),
          Text('- Sync freshness: $freshness'),
          const SizedBox(height: 8),
          Text(
            readiness.reason,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _buildLastWorkoutLabel(TodayOverviewData data) {
    if (data.lastWorkoutType == null || data.lastWorkoutAt == null) {
      return 'No completed sessions yet';
    }
    final date = DateFormat('MMM d').format(data.lastWorkoutAt!.toLocal());
    return '${data.lastWorkoutType} ($date)';
  }

  String _freshnessLabel(SyncFreshnessSummary freshness) {
    final age = freshness.age;
    if (age == null) {
      return 'Unknown';
    }
    final hours = age.inHours;
    if (hours < 1) {
      return 'Synced just now';
    }
    final freshnessLabel = freshness.isFresh ? 'fresh' : 'stale';
    return '$hours h ago ($freshnessLabel)';
  }

  String _readinessLabel(PlannerReadinessLevel level) {
    switch (level) {
      case PlannerReadinessLevel.high:
        return 'High';
      case PlannerReadinessLevel.moderate:
        return 'Moderate';
      case PlannerReadinessLevel.low:
        return 'Low';
      case PlannerReadinessLevel.unknown:
        return 'Unknown';
    }
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      avatar: const Icon(Icons.arrow_forward, size: 18),
    );
  }
}
