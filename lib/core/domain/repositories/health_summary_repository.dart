import '../models/health_summary_snapshot_model.dart';

abstract class HealthSummaryRepository {
  Future<void> saveSnapshot(HealthSummarySnapshotModel snapshot);
  Future<HealthSummarySnapshotModel?> getLatestSnapshot(String userId);
  Future<List<HealthSummarySnapshotModel>> getRecentSnapshots({
    required String userId,
    int limit = 30,
  });
}
