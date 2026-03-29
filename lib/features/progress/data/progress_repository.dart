import '../domain/progress_metric_point.dart';

abstract class ProgressRepository {
  Future<List<ProgressMetricPoint>> loadConsistencyTrend();
}
