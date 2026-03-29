class SleepSummary {
  const SleepSummary({
    required this.totalSleepMinutes,
    required this.sessionsCount,
  });

  final int totalSleepMinutes;
  final int sessionsCount;

  Map<String, dynamic> toJson() {
    return {
      'totalSleepMinutes': totalSleepMinutes,
      'sessionsCount': sessionsCount,
    };
  }

  factory SleepSummary.fromMap(Map<Object?, Object?> map) {
    return SleepSummary(
      totalSleepMinutes: (map['totalSleepMinutes'] as num?)?.toInt() ?? 0,
      sessionsCount: (map['sessionsCount'] as num?)?.toInt() ?? 0,
    );
  }
}

class ActivitySummary {
  const ActivitySummary({
    required this.steps,
    required this.activeEnergyKcal,
    required this.distanceMeters,
    required this.averageHeartRateBpm,
  });

  final int? steps;
  final double? activeEnergyKcal;
  final double? distanceMeters;
  final double? averageHeartRateBpm;

  Map<String, dynamic> toJson() {
    return {
      'steps': steps,
      'activeEnergyKcal': activeEnergyKcal,
      'distanceMeters': distanceMeters,
      'averageHeartRateBpm': averageHeartRateBpm,
    };
  }

  factory ActivitySummary.fromMap(Map<Object?, Object?> map) {
    return ActivitySummary(
      steps: (map['steps'] as num?)?.toInt(),
      activeEnergyKcal: (map['activeEnergyKcal'] as num?)?.toDouble(),
      distanceMeters: (map['distanceMeters'] as num?)?.toDouble(),
      averageHeartRateBpm: (map['averageHeartRateBpm'] as num?)?.toDouble(),
    );
  }
}

class RecentExerciseSummary {
  const RecentExerciseSummary({
    required this.startAt,
    required this.endAt,
    required this.exerciseType,
    this.title,
    this.exerciseTypeId,
  });

  final DateTime startAt;
  final DateTime endAt;
  final String exerciseType;
  final String? title;
  final int? exerciseTypeId;

  Map<String, dynamic> toJson() {
    return {
      'startEpochMs': startAt.millisecondsSinceEpoch,
      'endEpochMs': endAt.millisecondsSinceEpoch,
      'exerciseType': exerciseType,
      'title': title,
      'exerciseTypeId': exerciseTypeId,
    };
  }

  factory RecentExerciseSummary.fromMap(Map<Object?, Object?> map) {
    return RecentExerciseSummary(
      startAt: DateTime.fromMillisecondsSinceEpoch(
        (map['startEpochMs'] as num?)?.toInt() ?? 0,
      ),
      endAt: DateTime.fromMillisecondsSinceEpoch(
        (map['endEpochMs'] as num?)?.toInt() ?? 0,
      ),
      exerciseType: (map['exerciseType'] as String?) ?? 'Unknown',
      title: map['title'] as String?,
      exerciseTypeId: (map['exerciseTypeId'] as num?)?.toInt(),
    );
  }
}

class HealthSnapshot {
  const HealthSnapshot({
    required this.syncedAt,
    required this.sleepSummary,
    required this.activitySummary,
    required this.recentExercises,
    this.source = 'health_connect',
  });

  final String source;
  final DateTime syncedAt;
  final SleepSummary sleepSummary;
  final ActivitySummary activitySummary;
  final List<RecentExerciseSummary> recentExercises;

  Map<String, dynamic> toJson() {
    return {
      'source': source,
      'syncedAtEpochMs': syncedAt.millisecondsSinceEpoch,
      'sleepSummary': sleepSummary.toJson(),
      'activitySummary': activitySummary.toJson(),
      'recentExercises': recentExercises.map((item) => item.toJson()).toList(),
    };
  }

  factory HealthSnapshot.fromMap(Map<Object?, Object?> map) {
    final sleepMap = map['sleepSummary'] as Map<Object?, Object?>?;
    final activityMap = map['activitySummary'] as Map<Object?, Object?>?;
    final exerciseItems =
        (map['recentExercises'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<Map<Object?, Object?>>()
            .map(RecentExerciseSummary.fromMap)
            .toList(growable: false);

    return HealthSnapshot(
      source: (map['source'] as String?) ?? 'health_connect',
      syncedAt: DateTime.fromMillisecondsSinceEpoch(
        (map['syncedAtEpochMs'] as num?)?.toInt() ?? 0,
      ),
      sleepSummary:
          SleepSummary.fromMap(sleepMap ?? const <Object?, Object?>{}),
      activitySummary:
          ActivitySummary.fromMap(activityMap ?? const <Object?, Object?>{}),
      recentExercises: exerciseItems,
    );
  }
}
