import '../../../domain/models/health_summary_snapshot_model.dart';
import '../models/health_snapshot.dart';

abstract class HealthSnapshotStore {
  Future<void> persistSnapshot({
    required String userId,
    required HealthSnapshot snapshot,
  });

  Future<HealthSummarySnapshotModel?> getLatestSnapshot(String userId);

  Future<List<HealthSummarySnapshotModel>> getRecentSnapshots({
    required String userId,
    int limit = 30,
  });
}
