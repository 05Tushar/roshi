import '../../../domain/models/api_key_status_metadata_model.dart';

enum AiKeyDisplayStatus {
  notSet,
  valid,
  invalid,
  networkError,
  testPending,
}

class AiKeyState {
  const AiKeyState({
    required this.provider,
    required this.isInitialized,
    required this.hasKey,
    required this.status,
    required this.isSaving,
    required this.isTesting,
    required this.isDeleting,
    this.statusMessage,
    this.maskedKey,
    this.lastValidatedAt,
  });

  factory AiKeyState.initial({required AiProviderType provider}) {
    return AiKeyState(
      provider: provider,
      isInitialized: false,
      hasKey: false,
      status: AiKeyDisplayStatus.notSet,
      isSaving: false,
      isTesting: false,
      isDeleting: false,
      statusMessage: 'No key saved yet.',
    );
  }

  final AiProviderType provider;
  final bool isInitialized;
  final bool hasKey;
  final AiKeyDisplayStatus status;
  final bool isSaving;
  final bool isTesting;
  final bool isDeleting;
  final String? statusMessage;
  final String? maskedKey;
  final DateTime? lastValidatedAt;

  bool get isBusy => isSaving || isTesting || isDeleting;

  String get statusLabel {
    switch (status) {
      case AiKeyDisplayStatus.notSet:
        return 'Not set';
      case AiKeyDisplayStatus.valid:
        return 'Valid';
      case AiKeyDisplayStatus.invalid:
        return 'Invalid';
      case AiKeyDisplayStatus.networkError:
        return 'Network error';
      case AiKeyDisplayStatus.testPending:
        return 'Test pending';
    }
  }

  AiKeyState copyWith({
    AiProviderType? provider,
    bool? isInitialized,
    bool? hasKey,
    AiKeyDisplayStatus? status,
    bool? isSaving,
    bool? isTesting,
    bool? isDeleting,
    String? statusMessage,
    String? maskedKey,
    DateTime? lastValidatedAt,
    bool clearMessage = false,
  }) {
    return AiKeyState(
      provider: provider ?? this.provider,
      isInitialized: isInitialized ?? this.isInitialized,
      hasKey: hasKey ?? this.hasKey,
      status: status ?? this.status,
      isSaving: isSaving ?? this.isSaving,
      isTesting: isTesting ?? this.isTesting,
      isDeleting: isDeleting ?? this.isDeleting,
      statusMessage:
          clearMessage ? null : (statusMessage ?? this.statusMessage),
      maskedKey: maskedKey ?? this.maskedKey,
      lastValidatedAt: lastValidatedAt ?? this.lastValidatedAt,
    );
  }
}
