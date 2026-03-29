import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:roshi/core/domain/models/health_summary_snapshot_model.dart';
import 'package:roshi/core/health/domain/models/health_planner_summary.dart';
import 'package:roshi/core/health/domain/services/health_summary_aggregation_service.dart';

void main() {
  group('HealthSummaryAggregationService', () {
    const service = HealthSummaryAggregationService();

    test('returns empty summary when no snapshots exist', () {
      final now = DateTime(2026, 3, 29, 12);
      final summary = service.aggregate(snapshots: const [], now: now);

      expect(summary.hasData, isFalse);
      expect(summary.lastNightSleepMinutes, isNull);
      expect(summary.readinessIndicator.level, PlannerReadinessLevel.unknown);
      expect(summary.syncFreshness.isFresh, isFalse);
    });

    test('computes planner summary from recent snapshots', () {
      final now = DateTime(2026, 3, 29, 12);
      final latest = _snapshot(
        id: 's1',
        capturedAt: now.subtract(const Duration(hours: 2)),
        sleepMinutes: 420,
        steps: 9500,
        activeEnergyKcal: 520,
        restingHr: 58,
        rawPayloadJson: _payloadWithExercises(now),
      );
      final yesterday = _snapshot(
        id: 's2',
        capturedAt: now.subtract(const Duration(days: 1, hours: 2)),
        sleepMinutes: 390,
        steps: 7000,
        activeEnergyKcal: 410,
        restingHr: 62,
      );
      final earlier = _snapshot(
        id: 's3',
        capturedAt: now.subtract(const Duration(days: 3)),
        sleepMinutes: 360,
        steps: 6200,
        activeEnergyKcal: 350,
        restingHr: 66,
      );

      final summary = service.aggregate(
        snapshots: [yesterday, earlier, latest],
        now: now,
      );

      expect(summary.lastNightSleepMinutes, 420);
      expect(summary.sevenDayAverageSleepMinutes, closeTo(390.0, 0.01));
      expect(summary.yesterdayStepCount, 7000);
      expect(summary.recentExerciseSummary.sessionCount, 2);
      expect(summary.recentExerciseSummary.totalMinutes, 75);
      expect(summary.heartRateSummary.sevenDayAverageBpm, closeTo(62.0, 0.01));
      expect(summary.syncFreshness.isFresh, isTrue);
      expect(summary.readinessIndicator.level, PlannerReadinessLevel.high);
    });

    test('marks stale sync and lowers readiness', () {
      final now = DateTime(2026, 3, 29, 12);
      final staleSnapshot = _snapshot(
        id: 's4',
        capturedAt: now.subtract(const Duration(days: 2)),
        sleepMinutes: 280,
        steps: 2200,
        activeEnergyKcal: 120,
        restingHr: 88,
      );

      final summary = service.aggregate(
        snapshots: [staleSnapshot],
        now: now,
      );

      expect(summary.syncFreshness.isFresh, isFalse);
      expect(summary.readinessIndicator.level, PlannerReadinessLevel.low);
      expect(summary.readinessIndicator.score, lessThan(50));
    });
  });
}

HealthSummarySnapshotModel _snapshot({
  required String id,
  required DateTime capturedAt,
  required int sleepMinutes,
  required int steps,
  required double activeEnergyKcal,
  required double restingHr,
  String? rawPayloadJson,
}) {
  return HealthSummarySnapshotModel(
    id: id,
    userProfileId: 'primary-user',
    source: 'health_connect',
    capturedAt: capturedAt,
    restingHr: restingHr,
    hrvMs: null,
    sleepMinutes: sleepMinutes,
    steps: steps,
    activeEnergyKcal: activeEnergyKcal,
    readinessScore: null,
    rawPayloadJson: rawPayloadJson,
    createdAt: capturedAt,
  );
}

String _payloadWithExercises(DateTime now) {
  return jsonEncode(
    {
      'source': 'health_connect',
      'syncedAtEpochMs': now.millisecondsSinceEpoch,
      'sleepSummary': {
        'totalSleepMinutes': 420,
        'sessionsCount': 1,
      },
      'activitySummary': {
        'steps': 9500,
        'activeEnergyKcal': 520.0,
        'distanceMeters': 4200.0,
        'averageHeartRateBpm': 58.0,
      },
      'recentExercises': [
        {
          'startEpochMs': now
              .subtract(const Duration(days: 1, hours: 3))
              .millisecondsSinceEpoch,
          'endEpochMs': now
              .subtract(const Duration(days: 1, hours: 2, minutes: 15))
              .millisecondsSinceEpoch,
          'exerciseType': 'type_1',
          'title': 'Run',
          'exerciseTypeId': 1,
        },
        {
          'startEpochMs': now
              .subtract(const Duration(days: 2, hours: 4))
              .millisecondsSinceEpoch,
          'endEpochMs': now
              .subtract(const Duration(days: 2, hours: 3, minutes: 30))
              .millisecondsSinceEpoch,
          'exerciseType': 'type_2',
          'title': 'Cycle',
          'exerciseTypeId': 2,
        },
      ],
    },
  );
}
