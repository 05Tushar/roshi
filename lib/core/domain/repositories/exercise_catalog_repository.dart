import '../models/exercise_model.dart';

abstract class ExerciseCatalogRepository {
  Future<List<ExerciseModel>> getAllExercises();
  Future<List<ExerciseModel>> searchExercises(String query);
  Future<ExerciseModel?> getById(String id);
  Future<void> upsertExercise(ExerciseModel exercise);
}
