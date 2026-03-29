import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../../../settings/presentation/providers/app_settings_provider.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RoshiScaffold(
      title: 'Welcome to Roshi',
      showBottomNav: false,
      showDrawer: false,
      body: FeaturePlaceholderView(
        title: 'Onboarding',
        description:
            'Collect profile basics, gym goal, equipment preferences, and permissions for Health Connect in this flow.',
        cta: FilledButton(
          onPressed: () {
            ref.read(appSettingsProvider.notifier).completeOnboarding();
            context.go(AppRoutes.homePath);
          },
          child: const Text('Complete Onboarding'),
        ),
      ),
    );
  }
}
