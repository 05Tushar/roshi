import 'package:drift/drift.dart';

import 'user_profiles_table.dart';

class WorkoutSessions extends Table {
  @override
  String get tableName => 'workout_sessions';

  TextColumn get id => text()();
  TextColumn get userProfileId => text()
      .nullable()
      .references(UserProfiles, #id, onDelete: KeyAction.setNull)();
  IntColumn get startedAt => integer()();
  IntColumn get endedAt => integer().nullable()();
  TextColumn get sessionType => text().withLength(min: 1, max: 80)();
  TextColumn get notes => text().nullable()();
  IntColumn get perceivedExertion => integer().nullable()();
  TextColumn get source => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
