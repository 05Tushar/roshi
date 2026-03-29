enum AiChatRole { system, user, assistant }

class AiChatMessageModel {
  const AiChatMessageModel({
    required this.id,
    required this.sessionId,
    required this.role,
    required this.content,
    required this.createdAt,
    this.metadataJson,
  });

  final String id;
  final String sessionId;
  final AiChatRole role;
  final String content;
  final String? metadataJson;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sessionId': sessionId,
      'role': role.name,
      'content': content,
      'metadataJson': metadataJson,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AiChatMessageModel.fromJson(Map<String, dynamic> json) {
    return AiChatMessageModel(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      role: AiChatRole.values.where((item) => item.name == json['role']).first,
      content: json['content'] as String,
      metadataJson: json['metadataJson'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
