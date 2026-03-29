import 'package:drift/drift.dart';

import '../../domain/models/ai_chat_message_model.dart';
import '../../domain/models/ai_chat_session_model.dart';
import '../../domain/repositories/ai_chat_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/iterable_extensions.dart';
import '../local/mappers/serialization_mappers.dart';

class AiChatRepositoryImpl implements AiChatRepository {
  AiChatRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<void> createSession(AiChatSessionModel session) {
    return _db.into(_db.aiChatSessions).insertOnConflictUpdate(
          AiChatSessionsCompanion(
            id: Value(session.id),
            userProfileId: Value(session.userProfileId),
            title: Value(session.title),
            contextWorkoutSessionId: Value(session.contextWorkoutSessionId),
            createdAt: Value(toEpochMs(session.createdAt)),
            updatedAt: Value(toEpochMs(session.updatedAt)),
            archivedAt: Value(session.archivedAt?.millisecondsSinceEpoch),
          ),
        );
  }

  @override
  Future<List<AiChatSessionModel>> getSessions({int limit = 30}) async {
    final rows = await (_db.select(_db.aiChatSessions)
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.updatedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(limit))
        .get();

    return rows
        .map(
          (row) => AiChatSessionModel(
            id: row.id,
            userProfileId: row.userProfileId,
            title: row.title,
            contextWorkoutSessionId: row.contextWorkoutSessionId,
            createdAt: fromEpochMs(row.createdAt),
            updatedAt: fromEpochMs(row.updatedAt),
            archivedAt:
                row.archivedAt == null ? null : fromEpochMs(row.archivedAt!),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> addMessage(AiChatMessageModel message) {
    return _db.into(_db.aiChatMessages).insertOnConflictUpdate(
          AiChatMessagesCompanion(
            id: Value(message.id),
            sessionId: Value(message.sessionId),
            role: Value(message.role.name),
            content: Value(message.content),
            metadataJson: Value(message.metadataJson),
            createdAt: Value(toEpochMs(message.createdAt)),
          ),
        );
  }

  @override
  Future<List<AiChatMessageModel>> getMessages(String sessionId) async {
    final rows = await (_db.select(_db.aiChatMessages)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.createdAt)]))
        .get();

    return rows
        .map(
          (row) => AiChatMessageModel(
            id: row.id,
            sessionId: row.sessionId,
            role: AiChatRole.values
                    .firstWhereOrNull((item) => item.name == row.role) ??
                AiChatRole.user,
            content: row.content,
            metadataJson: row.metadataJson,
            createdAt: fromEpochMs(row.createdAt),
          ),
        )
        .toList(growable: false);
  }
}
