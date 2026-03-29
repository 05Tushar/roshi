import 'package:drift/drift.dart';

import 'user_profiles_table.dart';
import 'workout_sessions_table.dart';

class RecommendationHistoryEntries extends Table {
  @override
  String get tableName => 'recommendation_history_entries';

  TextColumn get id => text()();
  TextColumn get userProfileId => text()
      .nullable()
      .references(UserProfiles, #id, onDelete: KeyAction.setNull)();
  TextColumn get workoutSessionId => text()
      .nullable()
      .references(WorkoutSessions, #id, onDelete: KeyAction.setNull)();
  TextColumn get modelName => text()();
  TextColumn get promptVersion => text().nullable()();
  TextColumn get inputSummary => text().nullable()();
  TextColumn get recommendationJson => text()();
  TextColumn get rationale => text().nullable()();
  BoolColumn get accepted => boolean().nullable()();
  TextColumn get feedback => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
