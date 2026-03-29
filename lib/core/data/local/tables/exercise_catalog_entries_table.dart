import 'package:drift/drift.dart';

class ExerciseCatalogEntries extends Table {
  @override
  String get tableName => 'exercise_catalog_entries';

  TextColumn get id => text()();
  TextColumn get slug => text().withLength(min: 1, max: 120)();
  TextColumn get name => text().withLength(min: 1, max: 180)();
  TextColumn get primaryMuscle => text().withLength(min: 1, max: 80)();
  TextColumn get secondaryMusclesJson => text()();
  TextColumn get equipment => text().withLength(min: 1, max: 80)();
  TextColumn get movementPattern => text().withLength(min: 1, max: 80)();
  TextColumn get instructions => text().withLength(min: 1, max: 3000)();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {slug},
      ];
}
