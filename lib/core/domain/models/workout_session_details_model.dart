import 'workout_exercise_model.dart';
import 'workout_session_model.dart';
import 'workout_set_model.dart';

class WorkoutExerciseWithSetsModel {
  const WorkoutExerciseWithSetsModel({
    required this.exercise,
    required this.sets,
  });

  final WorkoutExerciseModel exercise;
  final List<WorkoutSetModel> sets;
}

class WorkoutSessionDetailsModel {
  const WorkoutSessionDetailsModel({
    required this.session,
    required this.exercises,
  });

  final WorkoutSessionModel session;
  final List<WorkoutExerciseWithSetsModel> exercises;
}
