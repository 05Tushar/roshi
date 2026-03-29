import 'package:drift/drift.dart';

import 'exercise_catalog_entries_table.dart';
import 'workout_sessions_table.dart';

class WorkoutExercises extends Table {
  @override
  String get tableName => 'workout_exercises';

  TextColumn get id => text()();
  TextColumn get workoutSessionId =>
      text().references(WorkoutSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text()
      .nullable()
      .references(ExerciseCatalogEntries, #id, onDelete: KeyAction.setNull)();
  TextColumn get exerciseNameOverride => text().nullable()();
  IntColumn get orderIndex => integer()();
  TextColumn get notes => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
