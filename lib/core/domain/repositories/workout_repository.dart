import '../models/exercise_history_entry_model.dart';
import '../models/exercise_history_summary_model.dart';
import '../models/workout_exercise_model.dart';
import '../models/workout_session_details_model.dart';
import '../models/workout_session_model.dart';
import '../models/workout_session_summary_model.dart';
import '../models/workout_set_model.dart';

abstract class WorkoutRepository {
  Future<void> createSession(WorkoutSessionModel session);
  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  });

  Future<void> addWorkoutExercise(WorkoutExerciseModel exercise);
  Future<void> addWorkoutSet(WorkoutSetModel set);
  Future<void> deleteWorkoutExercise(String workoutExerciseId);
  Future<void> deleteWorkoutSet(String workoutSetId);

  Future<WorkoutSessionModel?> getActiveSession();
  Future<WorkoutSessionDetailsModel?> getSessionDetails(String sessionId);
  Future<List<WorkoutSessionModel>> getRecentSessions({int limit = 20});
  Future<List<WorkoutSessionSummaryModel>> getWorkoutHistory({int limit = 60});
  Future<List<ExerciseHistorySummaryModel>> getExerciseHistorySummaries({
    int limit = 100,
  });
  Future<List<ExerciseHistoryEntryModel>> getExerciseHistoryEntries({
    required String exerciseId,
    int limit = 40,
  });
}
