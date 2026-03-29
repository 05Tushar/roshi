import 'package:drift/drift.dart';

import '../../domain/models/workout_exercise_model.dart';
import '../../domain/models/workout_session_details_model.dart';
import '../../domain/models/workout_session_model.dart';
import '../../domain/models/workout_set_model.dart';
import '../../domain/repositories/workout_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/iterable_extensions.dart';
import '../local/mappers/serialization_mappers.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  WorkoutRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<void> createSession(WorkoutSessionModel session) {
    return _db.into(_db.workoutSessions).insertOnConflictUpdate(
          WorkoutSessionsCompanion(
            id: Value(session.id),
            userProfileId: Value(session.userProfileId),
            startedAt: Value(toEpochMs(session.startedAt)),
            endedAt: Value(session.endedAt?.millisecondsSinceEpoch),
            sessionType: Value(session.sessionType),
            notes: Value(session.notes),
            perceivedExertion: Value(session.perceivedExertion),
            source: Value(session.source.name),
            createdAt: Value(toEpochMs(session.createdAt)),
            updatedAt: Value(toEpochMs(session.updatedAt)),
          ),
        );
  }

  @override
  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  }) {
    return (_db.update(_db.workoutSessions)
          ..where((tbl) => tbl.id.equals(sessionId)))
        .write(
      WorkoutSessionsCompanion(
        endedAt: Value(toEpochMs(endedAt)),
        updatedAt: Value(toEpochMs(DateTime.now())),
      ),
    );
  }

  @override
  Future<void> addWorkoutExercise(WorkoutExerciseModel exercise) {
    return _db.into(_db.workoutExercises).insertOnConflictUpdate(
          WorkoutExercisesCompanion(
            id: Value(exercise.id),
            workoutSessionId: Value(exercise.workoutSessionId),
            exerciseId: Value(exercise.exerciseId),
            exerciseNameOverride: Value(exercise.exerciseNameOverride),
            orderIndex: Value(exercise.orderIndex),
            notes: Value(exercise.notes),
            createdAt: Value(toEpochMs(exercise.createdAt)),
            updatedAt: Value(toEpochMs(exercise.updatedAt)),
          ),
        );
  }

  @override
  Future<void> addWorkoutSet(WorkoutSetModel set) {
    return _db.into(_db.workoutSets).insertOnConflictUpdate(
          WorkoutSetsCompanion(
            id: Value(set.id),
            workoutExerciseId: Value(set.workoutExerciseId),
            setIndex: Value(set.setIndex),
            reps: Value(set.reps),
            weightKg: Value(set.weightKg),
            durationSeconds: Value(set.durationSeconds),
            distanceMeters: Value(set.distanceMeters),
            restSeconds: Value(set.restSeconds),
            rpe: Value(set.rpe),
            isWarmup: Value(set.isWarmup),
            completedAt: Value(set.completedAt?.millisecondsSinceEpoch),
            createdAt: Value(toEpochMs(set.createdAt)),
            updatedAt: Value(toEpochMs(set.updatedAt)),
          ),
        );
  }

  @override
  Future<WorkoutSessionDetailsModel?> getSessionDetails(
      String sessionId) async {
    final sessionRow = await (_db.select(_db.workoutSessions)
          ..where((tbl) => tbl.id.equals(sessionId)))
        .getSingleOrNull();
    if (sessionRow == null) {
      return null;
    }

    final exerciseRows = await (_db.select(_db.workoutExercises)
          ..where((tbl) => tbl.workoutSessionId.equals(sessionId))
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.orderIndex),
          ]))
        .get();

    final exerciseIds =
        exerciseRows.map((item) => item.id).toList(growable: false);
    final setRows = exerciseIds.isEmpty
        ? <WorkoutSet>[]
        : await (_db.select(_db.workoutSets)
              ..where((tbl) => tbl.workoutExerciseId.isIn(exerciseIds))
              ..orderBy([
                (tbl) => OrderingTerm(expression: tbl.setIndex),
              ]))
            .get();

    final setsByExercise = <String, List<WorkoutSetModel>>{};
    for (final set in setRows) {
      final mappedSets = setsByExercise.putIfAbsent(
          set.workoutExerciseId, () => <WorkoutSetModel>[]);
      mappedSets.add(_mapSet(set));
    }

    final exercises = exerciseRows
        .map(
          (exercise) => WorkoutExerciseWithSetsModel(
            exercise: _mapExercise(exercise),
            sets: setsByExercise[exercise.id] ?? const <WorkoutSetModel>[],
          ),
        )
        .toList(growable: false);

    return WorkoutSessionDetailsModel(
      session: _mapSession(sessionRow),
      exercises: exercises,
    );
  }

  @override
  Future<List<WorkoutSessionModel>> getRecentSessions({int limit = 20}) async {
    final rows = await (_db.select(_db.workoutSessions)
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.startedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(limit))
        .get();

    return rows.map(_mapSession).toList(growable: false);
  }

  WorkoutSessionModel _mapSession(WorkoutSession row) {
    return WorkoutSessionModel(
      id: row.id,
      userProfileId: row.userProfileId,
      startedAt: fromEpochMs(row.startedAt),
      endedAt: row.endedAt == null ? null : fromEpochMs(row.endedAt!),
      sessionType: row.sessionType,
      notes: row.notes,
      perceivedExertion: row.perceivedExertion,
      source: WorkoutSessionSource.values
              .firstWhereOrNull((item) => item.name == row.source) ??
          WorkoutSessionSource.manual,
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }

  WorkoutExerciseModel _mapExercise(WorkoutExercise row) {
    return WorkoutExerciseModel(
      id: row.id,
      workoutSessionId: row.workoutSessionId,
      exerciseId: row.exerciseId,
      exerciseNameOverride: row.exerciseNameOverride,
      orderIndex: row.orderIndex,
      notes: row.notes,
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }

  WorkoutSetModel _mapSet(WorkoutSet row) {
    return WorkoutSetModel(
      id: row.id,
      workoutExerciseId: row.workoutExerciseId,
      setIndex: row.setIndex,
      reps: row.reps,
      weightKg: row.weightKg,
      durationSeconds: row.durationSeconds,
      distanceMeters: row.distanceMeters,
      restSeconds: row.restSeconds,
      rpe: row.rpe,
      isWarmup: row.isWarmup,
      completedAt:
          row.completedAt == null ? null : fromEpochMs(row.completedAt!),
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }
}
