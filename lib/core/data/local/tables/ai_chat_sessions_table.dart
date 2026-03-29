import 'package:drift/drift.dart';

import 'user_profiles_table.dart';
import 'workout_sessions_table.dart';

class AiChatSessions extends Table {
  @override
  String get tableName => 'ai_chat_sessions';

  TextColumn get id => text()();
  TextColumn get userProfileId => text()
      .nullable()
      .references(UserProfiles, #id, onDelete: KeyAction.setNull)();
  TextColumn get title => text().withLength(min: 1, max: 180)();
  TextColumn get contextWorkoutSessionId => text()
      .nullable()
      .references(WorkoutSessions, #id, onDelete: KeyAction.setNull)();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  IntColumn get archivedAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
