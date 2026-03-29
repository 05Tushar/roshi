import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../../core/config/app_constants.dart';
import '../../../../../core/data/providers/repository_providers.dart';
import '../../../../../core/domain/models/exercise_model.dart';
import '../../../../../core/domain/models/workout_exercise_model.dart';
import '../../../../../core/domain/models/workout_session_model.dart';
import '../../../../../core/domain/models/workout_set_model.dart';
import '../../../../../core/domain/repositories/exercise_catalog_repository.dart';
import '../../../../../core/domain/repositories/workout_repository.dart';
import '../models/workout_logger_state.dart';

final workoutLoggerControllerProvider =
    StateNotifierProvider<WorkoutLoggerController, WorkoutLoggerState>((ref) {
  final controller = WorkoutLoggerController(
    workoutRepository: ref.watch(workoutRepositoryProvider),
    exerciseCatalogRepository: ref.watch(exerciseCatalogRepositoryProvider),
    uuid: const Uuid(),
  );
  controller.initialize();
  return controller;
});

class WorkoutLoggerController extends StateNotifier<WorkoutLoggerState> {
  WorkoutLoggerController({
    required WorkoutRepository workoutRepository,
    required ExerciseCatalogRepository exerciseCatalogRepository,
    required Uuid uuid,
  })  : _workoutRepository = workoutRepository,
        _exerciseCatalogRepository = exerciseCatalogRepository,
        _uuid = uuid,
        super(WorkoutLoggerState.initial());

  final WorkoutRepository _workoutRepository;
  final ExerciseCatalogRepository _exerciseCatalogRepository;
  final Uuid _uuid;

  Future<void> initialize() async {
    state = state.copyWith(isLoading: true, clearErrorMessage: true);
    try {
      final catalog = await _exerciseCatalogRepository.getAllExercises();
      final activeSession = await _workoutRepository.getActiveSession();
      final details = activeSession == null
          ? null
          : await _workoutRepository.getSessionDetails(activeSession.id);

      state = state.copyWith(
        isLoading: false,
        catalog: catalog,
        activeSession: activeSession,
        sessionDetails: details,
        clearErrorMessage: true,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage:
            'Could not load workout logger right now. Please try again.',
      );
    }
  }

  Future<void> startSession() async {
    if (state.isSaving) {
      return;
    }

    state = state.copyWith(
      isSaving: true,
      clearErrorMessage: true,
      clearInfoMessage: true,
    );
    try {
      final now = DateTime.now();
      final session = WorkoutSessionModel(
        id: _uuid.v4(),
        userProfileId: AppConstants.primaryUserId,
        startedAt: now,
        sessionType: 'Strength',
        source: WorkoutSessionSource.manual,
        createdAt: now,
        updatedAt: now,
      );
      await _workoutRepository.createSession(session);
      final details = await _workoutRepository.getSessionDetails(session.id);

      state = state.copyWith(
        isSaving: false,
        activeSession: session,
        sessionDetails: details,
        infoMessage: 'Workout started. Add exercises to begin logging.',
      );
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Could not start workout. Please retry.',
      );
    }
  }

  Future<void> updateSessionMetadata({
    required String sessionType,
    required String notes,
  }) async {
    final current = state.activeSession;
    if (current == null) {
      return;
    }

    final now = DateTime.now();
    final updated = WorkoutSessionModel(
      id: current.id,
      userProfileId: current.userProfileId,
      startedAt: current.startedAt,
      endedAt: current.endedAt,
      sessionType:
          sessionType.trim().isEmpty ? current.sessionType : sessionType.trim(),
      notes: notes.trim().isEmpty ? null : notes.trim(),
      perceivedExertion: current.perceivedExertion,
      source: current.source,
      createdAt: current.createdAt,
      updatedAt: now,
    );

    try {
      await _workoutRepository.createSession(updated);
      await _reloadActiveSession(
        infoMessage: 'Session details saved.',
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not save session details.',
      );
    }
  }

  Future<void> addExercise(ExerciseModel exercise) async {
    final session = await _ensureActiveSession();
    if (session == null) {
      return;
    }

    final details = state.sessionDetails;
    final orderIndex = details?.exercises.length ?? 0;
    final now = DateTime.now();
    final workoutExercise = WorkoutExerciseModel(
      id: _uuid.v4(),
      workoutSessionId: session.id,
      exerciseId: exercise.id,
      exerciseNameOverride: null,
      orderIndex: orderIndex,
      notes: null,
      createdAt: now,
      updatedAt: now,
    );

    try {
      await _workoutRepository.addWorkoutExercise(workoutExercise);
      await _reloadActiveSession(
        infoMessage: '${exercise.name} added to workout.',
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not add exercise. Please retry.',
      );
    }
  }

  Future<void> removeExercise(String workoutExerciseId) async {
    try {
      await _workoutRepository.deleteWorkoutExercise(workoutExerciseId);
      await _reloadActiveSession(
        infoMessage: 'Exercise removed.',
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not remove exercise.',
      );
    }
  }

  Future<void> saveExerciseNotes({
    required String workoutExerciseId,
    required String notes,
  }) async {
    final details = state.sessionDetails;
    if (details == null) {
      return;
    }

    final current = details.exercises
        .map((item) => item.exercise)
        .where((item) => item.id == workoutExerciseId)
        .firstOrNull;
    if (current == null) {
      return;
    }

    final now = DateTime.now();
    final updated = WorkoutExerciseModel(
      id: current.id,
      workoutSessionId: current.workoutSessionId,
      exerciseId: current.exerciseId,
      exerciseNameOverride: current.exerciseNameOverride,
      orderIndex: current.orderIndex,
      notes: notes.trim().isEmpty ? null : notes.trim(),
      createdAt: current.createdAt,
      updatedAt: now,
    );

    try {
      await _workoutRepository.addWorkoutExercise(updated);
      await _reloadActiveSession(
        infoMessage: 'Exercise notes saved.',
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not save exercise notes.',
      );
    }
  }

  Future<void> addSet(String workoutExerciseId) async {
    final details = state.sessionDetails;
    if (details == null) {
      return;
    }

    final target = details.exercises
        .where((item) => item.exercise.id == workoutExerciseId)
        .firstOrNull;
    if (target == null) {
      return;
    }

    final nextSetIndex = target.sets.length + 1;
    final now = DateTime.now();
    final set = WorkoutSetModel(
      id: _uuid.v4(),
      workoutExerciseId: workoutExerciseId,
      setIndex: nextSetIndex,
      reps: null,
      weightKg: null,
      durationSeconds: null,
      distanceMeters: null,
      restSeconds: null,
      rpe: null,
      isWarmup: false,
      completedAt: null,
      createdAt: now,
      updatedAt: now,
    );

    try {
      await _workoutRepository.addWorkoutSet(set);
      await _reloadActiveSession(
        infoMessage: 'Set added.',
      );
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not add set.',
      );
    }
  }

  Future<void> saveSet({
    required String workoutSetId,
    required int setIndex,
    required String workoutExerciseId,
    required String repsInput,
    required String weightInput,
    required String rpeInput,
  }) async {
    final details = state.sessionDetails;
    if (details == null) {
      return;
    }

    final allSets = details.exercises.expand((item) => item.sets);
    final current =
        allSets.where((item) => item.id == workoutSetId).firstOrNull;
    if (current == null) {
      return;
    }

    final reps = int.tryParse(repsInput.trim());
    final weightKg = double.tryParse(weightInput.trim());
    final rpe =
        rpeInput.trim().isEmpty ? null : double.tryParse(rpeInput.trim());

    if (repsInput.trim().isNotEmpty && reps == null) {
      state = state.copyWith(errorMessage: 'Reps must be a whole number.');
      return;
    }
    if (weightInput.trim().isNotEmpty && weightKg == null) {
      state = state.copyWith(errorMessage: 'Weight must be a number.');
      return;
    }
    if (rpeInput.trim().isNotEmpty && rpe == null) {
      state = state.copyWith(errorMessage: 'RPE must be a number.');
      return;
    }

    final now = DateTime.now();
    final updated = WorkoutSetModel(
      id: current.id,
      workoutExerciseId: workoutExerciseId,
      setIndex: setIndex,
      reps: reps,
      weightKg: weightKg,
      durationSeconds: current.durationSeconds,
      distanceMeters: current.distanceMeters,
      restSeconds: current.restSeconds,
      rpe: rpe,
      isWarmup: current.isWarmup,
      completedAt:
          (reps != null || weightKg != null || rpe != null) ? now : null,
      createdAt: current.createdAt,
      updatedAt: now,
    );

    try {
      await _workoutRepository.addWorkoutSet(updated);
      await _reloadActiveSession(infoMessage: 'Set saved.');
    } catch (_) {
      state = state.copyWith(errorMessage: 'Could not save set.');
    }
  }

  Future<void> removeSet(String workoutSetId) async {
    try {
      await _workoutRepository.deleteWorkoutSet(workoutSetId);
      await _reloadActiveSession(infoMessage: 'Set removed.');
    } catch (_) {
      state = state.copyWith(errorMessage: 'Could not remove set.');
    }
  }

  Future<void> completeWorkout() async {
    final session = state.activeSession;
    if (session == null) {
      return;
    }

    state = state.copyWith(
      isSaving: true,
      clearErrorMessage: true,
      clearInfoMessage: true,
    );
    try {
      await _workoutRepository.completeSession(
        sessionId: session.id,
        endedAt: DateTime.now(),
      );
      state = state.copyWith(
        isSaving: false,
        clearActiveSession: true,
        clearSessionDetails: true,
        infoMessage: 'Workout completed and saved to history.',
      );
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Could not complete workout. Please try again.',
      );
    }
  }

  void clearMessages() {
    state = state.copyWith(
      clearErrorMessage: true,
      clearInfoMessage: true,
    );
  }

  String resolveExerciseName(String? exerciseId, String? overrideName) {
    if (exerciseId != null) {
      final match =
          state.catalog.where((item) => item.id == exerciseId).firstOrNull;
      if (match != null) {
        return match.name;
      }
    }
    if (overrideName != null && overrideName.trim().isNotEmpty) {
      return overrideName.trim();
    }
    return 'Exercise';
  }

  Future<WorkoutSessionModel?> _ensureActiveSession() async {
    final session = state.activeSession;
    if (session != null) {
      return session;
    }

    await startSession();
    return state.activeSession;
  }

  Future<void> _reloadActiveSession({String? infoMessage}) async {
    final activeSession = await _workoutRepository.getActiveSession();
    final details = activeSession == null
        ? null
        : await _workoutRepository.getSessionDetails(activeSession.id);
    state = state.copyWith(
      activeSession: activeSession,
      sessionDetails: details,
      infoMessage: infoMessage,
      clearErrorMessage: true,
    );
  }
}

extension _IterableFirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
