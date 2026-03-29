import 'package:drift/drift.dart';

import '../../domain/models/exercise_history_entry_model.dart';
import '../../domain/models/exercise_history_summary_model.dart';
import '../../domain/models/workout_exercise_model.dart';
import '../../domain/models/workout_session_details_model.dart';
import '../../domain/models/workout_session_model.dart';
import '../../domain/models/workout_session_summary_model.dart';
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
  Future<void> deleteWorkoutExercise(String workoutExerciseId) {
    return (_db.delete(_db.workoutExercises)
          ..where((tbl) => tbl.id.equals(workoutExerciseId)))
        .go();
  }

  @override
  Future<void> deleteWorkoutSet(String workoutSetId) {
    return (_db.delete(_db.workoutSets)
          ..where((tbl) => tbl.id.equals(workoutSetId)))
        .go();
  }

  @override
  Future<WorkoutSessionModel?> getActiveSession() async {
    final row = await (_db.select(_db.workoutSessions)
          ..where((tbl) => tbl.endedAt.isNull())
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.startedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : _mapSession(row);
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

  @override
  Future<List<WorkoutSessionSummaryModel>> getWorkoutHistory({
    int limit = 60,
  }) async {
    final sessionRows = await (_db.select(_db.workoutSessions)
          ..where((tbl) => tbl.endedAt.isNotNull())
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.startedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(limit))
        .get();

    if (sessionRows.isEmpty) {
      return const <WorkoutSessionSummaryModel>[];
    }

    final sessionIds = sessionRows.map((row) => row.id).toList(growable: false);
    final exerciseRows = await (_db.select(_db.workoutExercises)
          ..where((tbl) => tbl.workoutSessionId.isIn(sessionIds)))
        .get();

    final exerciseIds =
        exerciseRows.map((row) => row.id).toList(growable: false);
    final setRows = exerciseIds.isEmpty
        ? const <WorkoutSet>[]
        : await (_db.select(_db.workoutSets)
              ..where((tbl) => tbl.workoutExerciseId.isIn(exerciseIds)))
            .get();

    final exercisesBySession = <String, List<WorkoutExercise>>{};
    for (final exercise in exerciseRows) {
      exercisesBySession
          .putIfAbsent(exercise.workoutSessionId, () => <WorkoutExercise>[])
          .add(exercise);
    }

    final setsByExercise = <String, List<WorkoutSet>>{};
    for (final set in setRows) {
      setsByExercise
          .putIfAbsent(set.workoutExerciseId, () => <WorkoutSet>[])
          .add(set);
    }

    return sessionRows.map((sessionRow) {
      final sessionExercises =
          exercisesBySession[sessionRow.id] ?? const <WorkoutExercise>[];
      var setCount = 0;
      var totalVolumeKg = 0.0;

      for (final exercise in sessionExercises) {
        final sets = setsByExercise[exercise.id] ?? const <WorkoutSet>[];
        setCount += sets.length;
        for (final set in sets) {
          if (set.reps != null && set.weightKg != null) {
            totalVolumeKg += set.reps! * set.weightKg!;
          }
        }
      }

      return WorkoutSessionSummaryModel(
        session: _mapSession(sessionRow),
        exerciseCount: sessionExercises.length,
        setCount: setCount,
        totalVolumeKg: totalVolumeKg,
      );
    }).toList(growable: false);
  }

  @override
  Future<List<ExerciseHistorySummaryModel>> getExerciseHistorySummaries({
    int limit = 100,
  }) async {
    final exerciseRows = await (_db.select(_db.workoutExercises)
          ..where((tbl) => tbl.exerciseId.isNotNull()))
        .get();

    if (exerciseRows.isEmpty) {
      return const <ExerciseHistorySummaryModel>[];
    }

    final sessionIds = exerciseRows
        .map((row) => row.workoutSessionId)
        .toSet()
        .toList(growable: false);
    final sessionRows = await (_db.select(_db.workoutSessions)
          ..where((tbl) => tbl.id.isIn(sessionIds)))
        .get();
    final sessionsById = {
      for (final row in sessionRows) row.id: row,
    };

    final workoutExerciseIds =
        exerciseRows.map((row) => row.id).toList(growable: false);
    final setRows = workoutExerciseIds.isEmpty
        ? const <WorkoutSet>[]
        : await (_db.select(_db.workoutSets)
              ..where((tbl) => tbl.workoutExerciseId.isIn(workoutExerciseIds)))
            .get();
    final setsByWorkoutExerciseId = <String, List<WorkoutSet>>{};
    for (final set in setRows) {
      setsByWorkoutExerciseId
          .putIfAbsent(set.workoutExerciseId, () => <WorkoutSet>[])
          .add(set);
    }

    final exerciseIds = exerciseRows
        .map((row) => row.exerciseId)
        .whereType<String>()
        .toSet()
        .toList(growable: false);
    final catalogRows = exerciseIds.isEmpty
        ? const <ExerciseCatalogEntry>[]
        : await (_db.select(_db.exerciseCatalogEntries)
              ..where((tbl) => tbl.id.isIn(exerciseIds)))
            .get();
    final catalogNameById = {
      for (final row in catalogRows) row.id: row.name,
    };

    final grouped = <String, _ExerciseHistoryAccumulator>{};
    for (final exerciseRow in exerciseRows) {
      final exerciseId = exerciseRow.exerciseId;
      if (exerciseId == null) {
        continue;
      }

      final session = sessionsById[exerciseRow.workoutSessionId];
      if (session == null || session.endedAt == null) {
        continue;
      }
      final performedAt = fromEpochMs(session.startedAt);
      final sets =
          setsByWorkoutExerciseId[exerciseRow.id] ?? const <WorkoutSet>[];

      final current = grouped.putIfAbsent(
        exerciseId,
        () => _ExerciseHistoryAccumulator(
          exerciseId: exerciseId,
          exerciseName: catalogNameById[exerciseId] ??
              exerciseRow.exerciseNameOverride ??
              'Unknown exercise',
        ),
      );
      current.totalSets += sets.length;
      current.sessionIds.add(exerciseRow.workoutSessionId);
      if (current.lastPerformedAt == null ||
          performedAt.isAfter(current.lastPerformedAt!)) {
        current.lastPerformedAt = performedAt;
      }
    }

    final items = grouped.values
        .map(
          (acc) => ExerciseHistorySummaryModel(
            exerciseId: acc.exerciseId,
            exerciseName: acc.exerciseName,
            sessionsCount: acc.sessionIds.length,
            totalSets: acc.totalSets,
            lastPerformedAt: acc.lastPerformedAt,
          ),
        )
        .toList(growable: false)
      ..sort((a, b) {
        final left = a.lastPerformedAt;
        final right = b.lastPerformedAt;
        if (left == null && right == null) {
          return 0;
        }
        if (left == null) {
          return 1;
        }
        if (right == null) {
          return -1;
        }
        return right.compareTo(left);
      });

    if (items.length <= limit) {
      return items;
    }
    return items.take(limit).toList(growable: false);
  }

  @override
  Future<List<ExerciseHistoryEntryModel>> getExerciseHistoryEntries({
    required String exerciseId,
    int limit = 40,
  }) async {
    final exerciseRows = await (_db.select(_db.workoutExercises)
          ..where((tbl) => tbl.exerciseId.equals(exerciseId)))
        .get();

    if (exerciseRows.isEmpty) {
      return const <ExerciseHistoryEntryModel>[];
    }

    final sessionIds = exerciseRows
        .map((row) => row.workoutSessionId)
        .toSet()
        .toList(growable: false);
    final sessionRows = await (_db.select(_db.workoutSessions)
          ..where((tbl) => tbl.id.isIn(sessionIds)))
        .get();
    final sessionById = {
      for (final row in sessionRows) row.id: row,
    };

    final catalogExercise = await (_db.select(_db.exerciseCatalogEntries)
          ..where((tbl) => tbl.id.equals(exerciseId)))
        .getSingleOrNull();
    final fallbackName = catalogExercise?.name ?? 'Exercise';

    final workoutExerciseIds =
        exerciseRows.map((row) => row.id).toSet().toList(growable: false);
    final setRows = workoutExerciseIds.isEmpty
        ? const <WorkoutSet>[]
        : await (_db.select(_db.workoutSets)
              ..where((tbl) => tbl.workoutExerciseId.isIn(workoutExerciseIds))
              ..orderBy([
                (tbl) => OrderingTerm(expression: tbl.setIndex),
              ]))
            .get();
    final setsByWorkoutExerciseId = <String, List<WorkoutSet>>{};
    for (final set in setRows) {
      setsByWorkoutExerciseId
          .putIfAbsent(set.workoutExerciseId, () => <WorkoutSet>[])
          .add(set);
    }

    final groupedBySession = <String, _ExerciseHistoryEntryAccumulator>{};
    for (final workoutExercise in exerciseRows) {
      final session = sessionById[workoutExercise.workoutSessionId];
      if (session == null || session.endedAt == null) {
        continue;
      }

      final sets =
          setsByWorkoutExerciseId[workoutExercise.id] ?? const <WorkoutSet>[];
      final mappedSets = sets.map(_mapSet).toList(growable: false);

      final acc = groupedBySession.putIfAbsent(
        session.id,
        () => _ExerciseHistoryEntryAccumulator(
          session: session,
          exerciseName: catalogExercise?.name ??
              workoutExercise.exerciseNameOverride ??
              fallbackName,
        ),
      );
      acc.sets.addAll(mappedSets);
    }

    final entries = groupedBySession.values.map((acc) {
      acc.sets.sort((a, b) => a.setIndex.compareTo(b.setIndex));
      var totalVolume = 0.0;
      double? bestWeight;
      for (final set in acc.sets) {
        if (set.reps != null && set.weightKg != null) {
          totalVolume += set.reps! * set.weightKg!;
          if (bestWeight == null || set.weightKg! > bestWeight) {
            bestWeight = set.weightKg;
          }
        }
      }

      return ExerciseHistoryEntryModel(
        exerciseId: exerciseId,
        exerciseName: acc.exerciseName,
        sessionId: acc.session.id,
        sessionType: acc.session.sessionType,
        sessionStartedAt: fromEpochMs(acc.session.startedAt),
        sessionEndedAt: acc.session.endedAt == null
            ? null
            : fromEpochMs(acc.session.endedAt!),
        sets: acc.sets.toList(growable: false),
        totalVolumeKg: totalVolume,
        bestWeightKg: bestWeight,
      );
    }).toList(growable: false)
      ..sort((a, b) => b.sessionStartedAt.compareTo(a.sessionStartedAt));

    if (entries.length <= limit) {
      return entries;
    }
    return entries.take(limit).toList(growable: false);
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

class _ExerciseHistoryAccumulator {
  _ExerciseHistoryAccumulator({
    required this.exerciseId,
    required this.exerciseName,
  });

  final String exerciseId;
  final String exerciseName;
  final Set<String> sessionIds = <String>{};
  int totalSets = 0;
  DateTime? lastPerformedAt;
}

class _ExerciseHistoryEntryAccumulator {
  _ExerciseHistoryEntryAccumulator({
    required this.session,
    required this.exerciseName,
  });

  final WorkoutSession session;
  final String exerciseName;
  final List<WorkoutSetModel> sets = <WorkoutSetModel>[];
}
