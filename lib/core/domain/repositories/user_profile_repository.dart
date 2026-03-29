import '../models/injury_restriction_model.dart';
import '../models/user_goal_preferences_model.dart';
import '../models/user_profile_model.dart';

abstract class UserProfileRepository {
  Future<UserProfileModel?> getUserProfile(String userId);
  Future<void> upsertUserProfile(UserProfileModel profile);

  Future<UserGoalPreferencesModel?> getGoalPreferences(String userId);
  Future<void> upsertGoalPreferences(UserGoalPreferencesModel preferences);

  Future<List<InjuryRestrictionModel>> getInjuriesAndRestrictions(
      String userId);
  Future<void> upsertInjuryOrRestriction(InjuryRestrictionModel restriction);
  Future<void> setRestrictionInactive({
    required String restrictionId,
    required DateTime endedAt,
  });
}
