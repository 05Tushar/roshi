import 'dart:convert';
import 'dart:math' as math;

import '../../../domain/models/health_summary_snapshot_model.dart';
import '../models/health_planner_summary.dart';
import '../models/health_snapshot.dart';

class HealthSummaryAggregationService {
  const HealthSummaryAggregationService();

  HealthPlannerSummary aggregate({
    required List<HealthSummarySnapshotModel> snapshots,
    DateTime? now,
  }) {
    final nowValue = now ?? DateTime.now();
    if (snapshots.isEmpty) {
      return HealthPlannerSummary.empty();
    }

    final sorted = snapshots.toList(growable: false)
      ..sort((a, b) => b.capturedAt.compareTo(a.capturedAt));
    final latest = sorted.first;

    final sevenDaysAgo = nowValue.subtract(const Duration(days: 7));
    final sevenDaySnapshots = sorted
        .where((item) => !item.capturedAt.isBefore(sevenDaysAgo))
        .toList(growable: false);

    final sleepValues = sevenDaySnapshots
        .map((item) => item.sleepMinutes)
        .whereType<int>()
        .toList(growable: false);
    final sevenDaySleepAvg = sleepValues.isEmpty
        ? null
        : sleepValues.reduce((a, b) => a + b) / sleepValues.length;

    final yesterday = DateTime(nowValue.year, nowValue.month, nowValue.day)
        .subtract(const Duration(days: 1));
    final yesterdaySnapshot = sorted.firstWhere(
      (item) {
        final captured = item.capturedAt;
        return captured.year == yesterday.year &&
            captured.month == yesterday.month &&
            captured.day == yesterday.day;
      },
      orElse: () => latest,
    );
    final yesterdaySteps = yesterdaySnapshot.steps ?? latest.steps;

    final recentExerciseSummary = _computeRecentExerciseSummary(latest);
    final latestHr = latest.restingHr;
    final sevenDayHrValues = sevenDaySnapshots
        .map((item) => item.restingHr)
        .whereType<double>()
        .toList(growable: false);
    final sevenDayHrAvg = sevenDayHrValues.isEmpty
        ? null
        : sevenDayHrValues.reduce((a, b) => a + b) / sevenDayHrValues.length;

    final freshness = _buildFreshness(
      now: nowValue,
      lastSyncAt: latest.capturedAt,
    );
    final loadSummary = _buildActivityLoadSummary(
      yesterdaySteps: yesterdaySteps,
      latestActiveEnergyKcal: latest.activeEnergyKcal,
      exerciseSessionCount: recentExerciseSummary.sessionCount,
    );
    final readiness = _buildReadiness(
      lastNightSleepMinutes: latest.sleepMinutes,
      yesterdaySteps: yesterdaySteps,
      latestRestingHr: latestHr,
      freshness: freshness,
    );

    return HealthPlannerSummary(
      lastNightSleepMinutes: latest.sleepMinutes,
      sevenDayAverageSleepMinutes: sevenDaySleepAvg,
      yesterdayStepCount: yesterdaySteps,
      recentExerciseSummary: recentExerciseSummary,
      activityLoadSummary: loadSummary,
      heartRateSummary: RestingHeartRateSummary(
        latestBpm: latestHr,
        sevenDayAverageBpm: sevenDayHrAvg,
      ),
      readinessIndicator: readiness,
      syncFreshness: freshness,
    );
  }

  RecentExercisePlannerSummary _computeRecentExerciseSummary(
    HealthSummarySnapshotModel latest,
  ) {
    final payload = latest.rawPayloadJson;
    if (payload == null || payload.trim().isEmpty) {
      return const RecentExercisePlannerSummary(
        sessionCount: 0,
        totalMinutes: 0,
      );
    }

    try {
      final decoded = jsonDecode(payload);
      if (decoded is! Map<String, dynamic>) {
        return const RecentExercisePlannerSummary(
          sessionCount: 0,
          totalMinutes: 0,
        );
      }
      final snapshot =
          HealthSnapshot.fromMap(Map<Object?, Object?>.from(decoded));
      final sessions = snapshot.recentExercises;
      if (sessions.isEmpty) {
        return const RecentExercisePlannerSummary(
          sessionCount: 0,
          totalMinutes: 0,
        );
      }

      final latestSession = sessions.reduce(
        (value, element) =>
            value.startAt.isAfter(element.startAt) ? value : element,
      );
      final totalMinutes = sessions.fold<int>(
        0,
        (sum, item) => sum + item.endAt.difference(item.startAt).inMinutes,
      );
      return RecentExercisePlannerSummary(
        sessionCount: sessions.length,
        totalMinutes: totalMinutes,
        latestSessionAt: latestSession.startAt,
        latestSessionTitle: latestSession.title,
      );
    } catch (_) {
      return const RecentExercisePlannerSummary(
        sessionCount: 0,
        totalMinutes: 0,
      );
    }
  }

  ActivityLoadSummary _buildActivityLoadSummary({
    required int? yesterdaySteps,
    required double? latestActiveEnergyKcal,
    required int exerciseSessionCount,
  }) {
    final stepFactor = ((yesterdaySteps ?? 0) / 8000).clamp(0, 1).toDouble();
    final energyFactor =
        ((latestActiveEnergyKcal ?? 0) / 500).clamp(0, 1).toDouble();
    final exerciseFactor = (exerciseSessionCount / 4).clamp(0, 1).toDouble();
    final score =
        (0.5 * stepFactor) + (0.3 * energyFactor) + (0.2 * exerciseFactor);
    final label = switch (score) {
      >= 0.75 => 'High',
      >= 0.45 => 'Moderate',
      _ => 'Low',
    };

    return ActivityLoadSummary(
      loadScore: score,
      loadLabel: label,
      yesterdaySteps: yesterdaySteps,
      latestActiveEnergyKcal: latestActiveEnergyKcal,
    );
  }

  ReadinessIndicator _buildReadiness({
    required int? lastNightSleepMinutes,
    required int? yesterdaySteps,
    required double? latestRestingHr,
    required SyncFreshnessSummary freshness,
  }) {
    var score = 50;
    final reasons = <String>[];

    if (lastNightSleepMinutes != null) {
      if (lastNightSleepMinutes >= 420) {
        score += 20;
        reasons.add('Sleep looked good');
      } else if (lastNightSleepMinutes >= 360) {
        score += 10;
        reasons.add('Sleep was acceptable');
      } else {
        score -= 10;
        reasons.add('Sleep was below target');
      }
    }

    if (yesterdaySteps != null) {
      if (yesterdaySteps >= 9000) {
        score += 12;
        reasons.add('Activity volume was strong');
      } else if (yesterdaySteps >= 6000) {
        score += 6;
        reasons.add('Activity volume was moderate');
      } else {
        score -= 6;
        reasons.add('Low activity volume');
      }
    }

    if (latestRestingHr != null) {
      if (latestRestingHr <= 62) {
        score += 8;
        reasons.add('Resting HR is favorable');
      } else if (latestRestingHr >= 82) {
        score -= 8;
        reasons.add('Resting HR is elevated');
      }
    }

    if (!freshness.isFresh) {
      score -= 10;
      reasons.add('Health sync is stale');
    }

    score = math.max(0, math.min(100, score));

    final level = switch (score) {
      >= 75 => PlannerReadinessLevel.high,
      >= 50 => PlannerReadinessLevel.moderate,
      _ => PlannerReadinessLevel.low,
    };

    return ReadinessIndicator(
      score: score,
      level: level,
      reason:
          reasons.isEmpty ? 'Insufficient health data' : reasons.join(' • '),
    );
  }

  SyncFreshnessSummary _buildFreshness({
    required DateTime now,
    required DateTime? lastSyncAt,
  }) {
    if (lastSyncAt == null) {
      return const SyncFreshnessSummary(
        lastSyncAt: null,
        age: null,
        isFresh: false,
      );
    }
    final age = now.difference(lastSyncAt);
    return SyncFreshnessSummary(
      lastSyncAt: lastSyncAt,
      age: age,
      isFresh: age <= const Duration(hours: 24),
    );
  }
}
