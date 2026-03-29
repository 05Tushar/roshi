import '../models/workout_exercise_model.dart';
import '../models/workout_session_details_model.dart';
import '../models/workout_session_model.dart';
import '../models/workout_set_model.dart';

abstract class WorkoutRepository {
  Future<void> createSession(WorkoutSessionModel session);
  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  });

  Future<void> addWorkoutExercise(WorkoutExerciseModel exercise);
  Future<void> addWorkoutSet(WorkoutSetModel set);

  Future<WorkoutSessionDetailsModel?> getSessionDetails(String sessionId);
  Future<List<WorkoutSessionModel>> getRecentSessions({int limit = 20});
}
