import 'package:drift/drift.dart';

import '../../domain/models/exercise_model.dart';
import '../../domain/repositories/exercise_catalog_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/serialization_mappers.dart';

class ExerciseCatalogRepositoryImpl implements ExerciseCatalogRepository {
  ExerciseCatalogRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<ExerciseModel>> getAllExercises() async {
    final rows = await (_db.select(_db.exerciseCatalogEntries)
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.name)]))
        .get();
    return rows.map(_map).toList(growable: false);
  }

  @override
  Future<ExerciseModel?> getById(String id) async {
    final row = await (_db.select(_db.exerciseCatalogEntries)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _map(row);
  }

  @override
  Future<List<ExerciseModel>> searchExercises(String query) async {
    final normalized = '%${query.trim().toLowerCase()}%';
    final rows = await (_db.select(_db.exerciseCatalogEntries)
          ..where(
            (tbl) =>
                tbl.name.lower().like(normalized) |
                tbl.slug.lower().like(normalized) |
                tbl.primaryMuscle.lower().like(normalized),
          )
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.name)]))
        .get();
    return rows.map(_map).toList(growable: false);
  }

  @override
  Future<void> upsertExercise(ExerciseModel exercise) {
    return _db.into(_db.exerciseCatalogEntries).insertOnConflictUpdate(
          ExerciseCatalogEntriesCompanion(
            id: Value(exercise.id),
            slug: Value(exercise.slug),
            name: Value(exercise.name),
            primaryMuscle: Value(exercise.primaryMuscle),
            secondaryMusclesJson:
                Value(encodeStringList(exercise.secondaryMuscles)),
            equipment: Value(exercise.equipment),
            movementPattern: Value(exercise.movementPattern),
            instructions: Value(exercise.instructions),
            isCustom: Value(exercise.isCustom),
            createdAt: Value(toEpochMs(exercise.createdAt)),
            updatedAt: Value(toEpochMs(exercise.updatedAt)),
          ),
        );
  }

  ExerciseModel _map(ExerciseCatalogEntry row) {
    return ExerciseModel(
      id: row.id,
      slug: row.slug,
      name: row.name,
      primaryMuscle: row.primaryMuscle,
      secondaryMuscles: decodeStringList(row.secondaryMusclesJson),
      equipment: row.equipment,
      movementPattern: row.movementPattern,
      instructions: row.instructions,
      isCustom: row.isCustom,
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }
}
