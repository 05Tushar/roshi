import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/data/providers/repository_providers.dart';
import '../../../../core/domain/models/exercise_history_entry_model.dart';
import '../../../../core/domain/models/exercise_history_summary_model.dart';
import '../../../../core/domain/models/exercise_model.dart';
import '../../../../core/domain/models/workout_session_details_model.dart';
import '../../../../core/domain/models/workout_session_summary_model.dart';

final workoutHistoryProvider =
    FutureProvider<List<WorkoutSessionSummaryModel>>((ref) async {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.getWorkoutHistory();
});

final exerciseHistorySummariesProvider =
    FutureProvider<List<ExerciseHistorySummaryModel>>((ref) async {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.getExerciseHistorySummaries();
});

final exerciseCatalogEntryProvider =
    FutureProvider.family<ExerciseModel?, String>((ref, exerciseId) async {
  final repository = ref.watch(exerciseCatalogRepositoryProvider);
  return repository.getById(exerciseId);
});

class SessionDetailViewData {
  const SessionDetailViewData({
    required this.details,
    required this.exerciseNamesById,
  });

  final WorkoutSessionDetailsModel details;
  final Map<String, String> exerciseNamesById;
}

final sessionDetailViewProvider =
    FutureProvider.family<SessionDetailViewData?, String>(
        (ref, sessionId) async {
  final workoutRepository = ref.watch(workoutRepositoryProvider);
  final exerciseRepository = ref.watch(exerciseCatalogRepositoryProvider);

  final details = await workoutRepository.getSessionDetails(sessionId);
  if (details == null) {
    return null;
  }

  final exerciseIds = details.exercises
      .map((item) => item.exercise.exerciseId)
      .whereType<String>()
      .toSet()
      .toList(growable: false);

  final namesById = <String, String>{};
  for (final exerciseId in exerciseIds) {
    final exercise = await exerciseRepository.getById(exerciseId);
    if (exercise != null) {
      namesById[exerciseId] = exercise.name;
    }
  }

  return SessionDetailViewData(
    details: details,
    exerciseNamesById: namesById,
  );
});

final exerciseHistoryEntriesProvider =
    FutureProvider.family<List<ExerciseHistoryEntryModel>, String>(
        (ref, exerciseId) async {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.getExerciseHistoryEntries(exerciseId: exerciseId);
});
