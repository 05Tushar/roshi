enum MessageRole { user, assistant }

class CoachChatMessage {
  const CoachChatMessage({
    required this.role,
    required this.text,
    required this.createdAtIso,
  });

  final MessageRole role;
  final String text;
  final String createdAtIso;
}
