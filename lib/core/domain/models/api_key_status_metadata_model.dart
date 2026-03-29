enum AiProviderType { gemini }

class ApiKeyStatusMetadataModel {
  const ApiKeyStatusMetadataModel({
    required this.id,
    required this.provider,
    required this.isConfigured,
    required this.createdAt,
    required this.updatedAt,
    this.lastValidatedAt,
    this.lastErrorAt,
    this.lastErrorMessage,
  });

  final String id;
  final AiProviderType provider;
  final bool isConfigured;
  final DateTime? lastValidatedAt;
  final DateTime? lastErrorAt;
  final String? lastErrorMessage;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provider': provider.name,
      'isConfigured': isConfigured,
      'lastValidatedAt': lastValidatedAt?.toIso8601String(),
      'lastErrorAt': lastErrorAt?.toIso8601String(),
      'lastErrorMessage': lastErrorMessage,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ApiKeyStatusMetadataModel.fromJson(Map<String, dynamic> json) {
    return ApiKeyStatusMetadataModel(
      id: json['id'] as String,
      provider: AiProviderType.values
          .where((item) => item.name == json['provider'])
          .first,
      isConfigured: json['isConfigured'] as bool,
      lastValidatedAt: json['lastValidatedAt'] == null
          ? null
          : DateTime.parse(json['lastValidatedAt'] as String),
      lastErrorAt: json['lastErrorAt'] == null
          ? null
          : DateTime.parse(json['lastErrorAt'] as String),
      lastErrorMessage: json['lastErrorMessage'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
