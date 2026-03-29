import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../../domain/models/health_summary_snapshot_model.dart';
import '../../domain/repositories/health_summary_repository.dart';
import '../domain/models/health_snapshot.dart';
import '../domain/services/health_snapshot_store.dart';

class DriftHealthSnapshotStore implements HealthSnapshotStore {
  DriftHealthSnapshotStore({
    required HealthSummaryRepository repository,
    required Uuid uuid,
  })  : _repository = repository,
        _uuid = uuid;

  final HealthSummaryRepository _repository;
  final Uuid _uuid;

  @override
  Future<HealthSummarySnapshotModel?> getLatestSnapshot(String userId) {
    return _repository.getLatestSnapshot(userId);
  }

  @override
  Future<List<HealthSummarySnapshotModel>> getRecentSnapshots({
    required String userId,
    int limit = 30,
  }) {
    return _repository.getRecentSnapshots(userId: userId, limit: limit);
  }

  @override
  Future<void> persistSnapshot({
    required String userId,
    required HealthSnapshot snapshot,
  }) {
    final now = DateTime.now();
    final model = HealthSummarySnapshotModel(
      id: _uuid.v4(),
      userProfileId: userId,
      source: snapshot.source,
      capturedAt: snapshot.syncedAt,
      restingHr: snapshot.activitySummary.averageHeartRateBpm,
      hrvMs: null,
      sleepMinutes: snapshot.sleepSummary.totalSleepMinutes,
      steps: snapshot.activitySummary.steps,
      activeEnergyKcal: snapshot.activitySummary.activeEnergyKcal,
      readinessScore: null,
      rawPayloadJson: jsonEncode(snapshot.toJson()),
      createdAt: now,
    );
    return _repository.saveSnapshot(model);
  }
}
