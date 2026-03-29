import 'package:drift/drift.dart';

import 'ai_chat_sessions_table.dart';

class AiChatMessages extends Table {
  @override
  String get tableName => 'ai_chat_messages';

  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(AiChatSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get role => text()();
  TextColumn get content => text().withLength(min: 1, max: 12000)();
  TextColumn get metadataJson => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
