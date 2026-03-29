import 'app_constants.dart';

class AppConfig {
  const AppConfig._();

  static const String recommendationJsonSchemaVersion = 'v1';
  static const String recommendationJsonType = 'next_workout_recommendation';

  static bool get aiKeyOptional => !AppConstants.requireApiKeyForCoreTracking;
}
