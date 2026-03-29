import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../models/profile_overview.dart';
import '../providers/profile_overview_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileOverview = ref.watch(profileOverviewProvider);

    return RoshiScaffold(
      title: 'Profile',
      showBottomNav: false,
      body: profileOverview.when(
        data: (overview) {
          if (overview == null) {
            return _EmptyProfile(
              onStartOnboarding: () => context.go(AppRoutes.onboardingPath),
            );
          }

          return _ProfileContent(
            overview: overview,
            onEdit: () => context.go('${AppRoutes.onboardingPath}?mode=edit'),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Failed to load profile: $error'),
          ),
        ),
      ),
    );
  }
}

class _EmptyProfile extends StatelessWidget {
  const _EmptyProfile({required this.onStartOnboarding});

  final VoidCallback onStartOnboarding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person_outline, size: 42),
                const SizedBox(height: 12),
                Text(
                  'No profile found yet',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Complete onboarding to personalize recommendations.',
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: onStartOnboarding,
                  child: const Text('Start onboarding'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({
    required this.overview,
    required this.onEdit,
  });

  final ProfileOverview overview;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final profile = overview.profile;
    final goals = overview.goalPreferences;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        profile.displayName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Age: ${profile.age ?? '-'}'),
                Text(
                  'Sex: ${profile.biologicalSex == null ? '-' : _titleCase(profile.biologicalSex!.name)}',
                ),
                Text(
                    'Height: ${profile.heightCm?.toStringAsFixed(1) ?? '-'} cm'),
                Text(
                    'Weight: ${profile.weightKg?.toStringAsFixed(1) ?? '-'} kg'),
                Text(
                  'Experience: ${profile.trainingExperience == null ? '-' : _titleCase(profile.trainingExperience!.name)}',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Goals & Preferences',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Primary goal: ${goals?.primaryGoal ?? '-'}'),
                Text('Training style: ${goals?.preferredSplit ?? '-'}'),
                Text(
                  'Typical duration: ${goals?.preferredSessionMinutes.toString() ?? '-'} min',
                ),
                Text(
                  'Equipment: ${goals == null ? '-' : goals.equipmentAccess.join(', ')}',
                ),
                Text(
                  'AI setup prompt: ${goals?.aiSetupPrompt?.isNotEmpty == true ? goals!.aiSetupPrompt : 'Not provided'}',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Restrictions',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                if (overview.activeRestrictions.isEmpty)
                  const Text('None')
                else
                  ...overview.activeRestrictions.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        '${item.bodyRegion}: ${_titleCase(item.severity.name)} ${_titleCase(item.restrictionType.name)}',
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
