import '../domain/today_snapshot.dart';

abstract class HomeRepository {
  Future<TodaySnapshot> readTodaySnapshot();
}

class HomeLocalRepository implements HomeRepository {
  @override
  Future<TodaySnapshot> readTodaySnapshot() async {
    return const TodaySnapshot(
      lastWorkoutLabel: 'Upper Body - 2 days ago',
      readinessScore: 74,
      hasApiKey: false,
    );
  }
}
