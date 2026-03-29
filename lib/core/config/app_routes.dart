class AppRoutes {
  const AppRoutes._();

  static const String splashPath = '/splash';
  static const String onboardingPath = '/onboarding';
  static const String homePath = '/home';
  static const String workoutLoggerPath = '/workout-logger';
  static const String recommendationDetailsPath = '/recommendation-details';
  static const String aiCoachChatPath = '/ai-coach-chat';
  static const String historyPath = '/history';
  static const String progressPath = '/progress';
  static const String integrationsPath = '/integrations';
  static const String settingsPath = '/settings';
  static const String profilePath = '/profile';
  static const String aiKeySettingsPath = '/ai-key-settings';
  static const String workoutSessionDetailPathTemplate =
      '/history/session/:sessionId';
  static const String exerciseHistoryPathTemplate =
      '/history/exercise/:exerciseId';

  static String workoutSessionDetailPath(String sessionId) =>
      '/history/session/$sessionId';

  static String exerciseHistoryPath(String exerciseId) =>
      '/history/exercise/$exerciseId';
}
