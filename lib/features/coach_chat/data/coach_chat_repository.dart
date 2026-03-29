import '../domain/coach_chat_message.dart';

abstract class CoachChatRepository {
  Future<List<CoachChatMessage>> getConversation();
  Future<void> appendMessage(CoachChatMessage message);
}
