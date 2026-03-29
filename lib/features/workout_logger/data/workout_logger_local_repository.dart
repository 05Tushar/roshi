import '../domain/workout_log_entry.dart';

abstract class WorkoutLoggerRepository {
  Future<void> saveWorkout(WorkoutLogEntry entry);
  Future<List<WorkoutLogEntry>> getRecentWorkouts();
}
