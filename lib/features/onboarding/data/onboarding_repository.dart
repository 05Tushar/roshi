import '../domain/onboarding_profile.dart';

abstract class OnboardingRepository {
  Future<void> saveProfile(OnboardingProfile profile);
  Future<OnboardingProfile?> readProfile();
}
