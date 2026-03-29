import 'package:drift/drift.dart';

import '../../domain/models/health_summary_snapshot_model.dart';
import '../../domain/repositories/health_summary_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/serialization_mappers.dart';

class HealthSummaryRepositoryImpl implements HealthSummaryRepository {
  HealthSummaryRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<void> saveSnapshot(HealthSummarySnapshotModel snapshot) {
    return _db.into(_db.healthSummarySnapshots).insertOnConflictUpdate(
          HealthSummarySnapshotsCompanion(
            id: Value(snapshot.id),
            userProfileId: Value(snapshot.userProfileId),
            source: Value(snapshot.source),
            capturedAt: Value(toEpochMs(snapshot.capturedAt)),
            restingHr: Value(snapshot.restingHr),
            hrvMs: Value(snapshot.hrvMs),
            sleepMinutes: Value(snapshot.sleepMinutes),
            steps: Value(snapshot.steps),
            activeEnergyKcal: Value(snapshot.activeEnergyKcal),
            readinessScore: Value(snapshot.readinessScore),
            rawPayloadJson: Value(snapshot.rawPayloadJson),
            createdAt: Value(toEpochMs(snapshot.createdAt)),
          ),
        );
  }

  @override
  Future<HealthSummarySnapshotModel?> getLatestSnapshot(String userId) async {
    final row = await (_db.select(_db.healthSummarySnapshots)
          ..where((tbl) => tbl.userProfileId.equals(userId))
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.capturedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(1))
        .getSingleOrNull();

    return row == null ? null : _map(row);
  }

  @override
  Future<List<HealthSummarySnapshotModel>> getRecentSnapshots({
    required String userId,
    int limit = 30,
  }) async {
    final rows = await (_db.select(_db.healthSummarySnapshots)
          ..where((tbl) => tbl.userProfileId.equals(userId))
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.capturedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(limit))
        .get();

    return rows.map(_map).toList(growable: false);
  }

  HealthSummarySnapshotModel _map(HealthSummarySnapshot row) {
    return HealthSummarySnapshotModel(
      id: row.id,
      userProfileId: row.userProfileId,
      source: row.source,
      capturedAt: fromEpochMs(row.capturedAt),
      restingHr: row.restingHr,
      hrvMs: row.hrvMs,
      sleepMinutes: row.sleepMinutes,
      steps: row.steps,
      activeEnergyKcal: row.activeEnergyKcal,
      readinessScore: row.readinessScore,
      rawPayloadJson: row.rawPayloadJson,
      createdAt: fromEpochMs(row.createdAt),
    );
  }
}
