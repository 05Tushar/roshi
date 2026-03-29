import '../models/ai_chat_message_model.dart';
import '../models/ai_chat_session_model.dart';

abstract class AiChatRepository {
  Future<void> createSession(AiChatSessionModel session);
  Future<List<AiChatSessionModel>> getSessions({int limit = 30});
  Future<void> addMessage(AiChatMessageModel message);
  Future<List<AiChatMessageModel>> getMessages(String sessionId);
}
