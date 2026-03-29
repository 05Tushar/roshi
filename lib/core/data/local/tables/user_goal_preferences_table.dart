import 'package:drift/drift.dart';

import 'user_profiles_table.dart';

class UserGoalPreferences extends Table {
  @override
  String get tableName => 'user_goal_preferences';

  TextColumn get id => text()();
  TextColumn get userProfileId =>
      text().references(UserProfiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get primaryGoal => text().withLength(min: 1, max: 120)();
  IntColumn get targetWorkoutsPerWeek => integer()();
  IntColumn get preferredSessionMinutes => integer()();
  TextColumn get preferredSplit => text().nullable()();
  TextColumn get aiSetupPrompt => text().nullable()();
  TextColumn get equipmentAccessJson => text()();
  TextColumn get notes => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
