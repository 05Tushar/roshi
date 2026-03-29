import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:roshi/core/data/providers/repository_providers.dart';
import 'package:roshi/core/domain/models/injury_restriction_model.dart';
import 'package:roshi/core/domain/models/user_goal_preferences_model.dart';
import 'package:roshi/core/domain/models/user_profile_model.dart';
import 'package:roshi/core/domain/repositories/user_profile_repository.dart';
import 'package:roshi/features/onboarding/presentation/screens/onboarding_screen.dart';

void main() {
  testWidgets('Onboarding renders first step', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          userProfileRepositoryProvider.overrideWithValue(
            _FakeUserProfileRepository(),
          ),
        ],
        child: const MaterialApp(home: OnboardingScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Step 1 of 7'), findsOneWidget);
    expect(find.text('Who are you?'), findsOneWidget);
  });
}

class _FakeUserProfileRepository implements UserProfileRepository {
  @override
  Future<UserProfileModel?> getUserProfile(String userId) async => null;

  @override
  Future<void> upsertUserProfile(UserProfileModel profile) async {}

  @override
  Future<UserGoalPreferencesModel?> getGoalPreferences(String userId) async =>
      null;

  @override
  Future<void> upsertGoalPreferences(
      UserGoalPreferencesModel preferences) async {}

  @override
  Future<List<InjuryRestrictionModel>> getInjuriesAndRestrictions(
    String userId,
  ) async =>
      const <InjuryRestrictionModel>[];

  @override
  Future<void> upsertInjuryOrRestriction(
    InjuryRestrictionModel restriction,
  ) async {}

  @override
  Future<void> setRestrictionInactive({
    required String restrictionId,
    required DateTime endedAt,
  }) async {}
}
