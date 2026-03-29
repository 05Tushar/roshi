import '../../../../core/domain/models/injury_restriction_model.dart';
import '../../../../core/domain/models/user_goal_preferences_model.dart';
import '../../../../core/domain/models/user_profile_model.dart';

class ProfileOverview {
  const ProfileOverview({
    required this.profile,
    required this.goalPreferences,
    required this.activeRestrictions,
  });

  final UserProfileModel profile;
  final UserGoalPreferencesModel? goalPreferences;
  final List<InjuryRestrictionModel> activeRestrictions;
}
