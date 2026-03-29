import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../config/app_constants.dart';
import '../../domain/models/api_key_status_metadata_model.dart';

abstract class AiKeyStorageService {
  Future<void> saveKey({
    required AiProviderType provider,
    required String rawKey,
  });

  Future<String?> readKey(AiProviderType provider);

  Future<void> deleteKey(AiProviderType provider);

  Future<bool> hasKey(AiProviderType provider);
}

class SecureAiKeyStorageService implements AiKeyStorageService {
  SecureAiKeyStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const AndroidOptions _androidOptions = AndroidOptions(
    encryptedSharedPreferences: true,
  );

  static const IOSOptions _iosOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  );

  @override
  Future<void> saveKey({
    required AiProviderType provider,
    required String rawKey,
  }) {
    return _storage.write(
      key: _storageKey(provider),
      value: rawKey,
      aOptions: _androidOptions,
      iOptions: _iosOptions,
    );
  }

  @override
  Future<String?> readKey(AiProviderType provider) {
    return _storage.read(
      key: _storageKey(provider),
      aOptions: _androidOptions,
      iOptions: _iosOptions,
    );
  }

  @override
  Future<void> deleteKey(AiProviderType provider) {
    return _storage.delete(
      key: _storageKey(provider),
      aOptions: _androidOptions,
      iOptions: _iosOptions,
    );
  }

  @override
  Future<bool> hasKey(AiProviderType provider) async {
    final value = await readKey(provider);
    return value != null && value.trim().isNotEmpty;
  }

  String _storageKey(AiProviderType provider) {
    switch (provider) {
      case AiProviderType.gemini:
        return AppConstants.keyGeminiApiKey;
    }
  }
}
