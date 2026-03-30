class AppConstants {
  const AppConstants._();

  static const String appName = 'Roshi';
  static const String appTagline = 'Train with data. Improve with AI.';
  static const String primaryUserId = 'primary-user';

  // Local-first MVP guardrails.
  static const bool enableBackend = false;
  static const bool requireApiKeyForCoreTracking = false;

  // Storage keys.
  static const String keyOnboardingDone = 'onboarding_done';
  static const String keyThemeMode = 'theme_mode';
  static const String keyGeminiApiKey = 'gemini_api_key';

  // AI defaults.
  static const String defaultGeminiPlannerModel = 'gemini-1.5-flash';
}
