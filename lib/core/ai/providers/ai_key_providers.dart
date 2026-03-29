import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/gemini_ai_provider_client.dart';
import '../data/secure_ai_key_storage_service.dart';
import '../domain/ai_provider_client.dart';

final aiKeyStorageServiceProvider = Provider<AiKeyStorageService>((ref) {
  return SecureAiKeyStorageService();
});

final aiProviderClientProvider = Provider<AiProviderClient>((ref) {
  return GeminiAiProviderClient();
});
