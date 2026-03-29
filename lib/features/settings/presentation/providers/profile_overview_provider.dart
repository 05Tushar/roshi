import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/data/providers/repository_providers.dart';
import '../models/profile_overview.dart';

final profileOverviewProvider = FutureProvider<ProfileOverview?>((ref) async {
  final repository = ref.watch(userProfileRepositoryProvider);
  const userId = AppConstants.primaryUserId;

  final profile = await repository.getUserProfile(userId);
  if (profile == null) {
    return null;
  }

  final goals = await repository.getGoalPreferences(userId);
  final restrictions = await repository.getInjuriesAndRestrictions(userId);

  return ProfileOverview(
    profile: profile,
    goalPreferences: goals,
    activeRestrictions:
        restrictions.where((item) => item.isActive).toList(growable: false),
  );
});
