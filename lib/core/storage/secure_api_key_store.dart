import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../config/app_constants.dart';

class SecureApiKeyStore {
  SecureApiKeyStore({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<void> saveGeminiApiKey(String value) {
    return _storage.write(key: AppConstants.keyGeminiApiKey, value: value);
  }

  Future<String?> readGeminiApiKey() {
    return _storage.read(key: AppConstants.keyGeminiApiKey);
  }

  Future<void> clearGeminiApiKey() {
    return _storage.delete(key: AppConstants.keyGeminiApiKey);
  }
}
