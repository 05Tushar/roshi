import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../config/app_constants.dart';
import '../../config/app_routes.dart';

class RoshiNavigationDrawer extends StatelessWidget {
  const RoshiNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                AppConstants.appTagline,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const Divider(),
        _DrawerDestination(
          label: 'Today',
          icon: Icons.today,
          onTap: () => context.go(AppRoutes.homePath),
        ),
        _DrawerDestination(
          label: 'Workout Logger',
          icon: Icons.fitness_center,
          onTap: () => context.go(AppRoutes.workoutLoggerPath),
        ),
        _DrawerDestination(
          label: 'Recommendation',
          icon: Icons.auto_awesome,
          onTap: () => context.go(AppRoutes.recommendationDetailsPath),
        ),
        _DrawerDestination(
          label: 'AI Coach Chat',
          icon: Icons.chat_bubble_outline,
          onTap: () => context.go(AppRoutes.aiCoachChatPath),
        ),
        _DrawerDestination(
          label: 'History',
          icon: Icons.history,
          onTap: () => context.go(AppRoutes.historyPath),
        ),
        _DrawerDestination(
          label: 'Progress',
          icon: Icons.show_chart,
          onTap: () => context.go(AppRoutes.progressPath),
        ),
        _DrawerDestination(
          label: 'Integrations',
          icon: Icons.sync,
          onTap: () => context.go(AppRoutes.integrationsPath),
        ),
        _DrawerDestination(
          label: 'Settings',
          icon: Icons.settings,
          onTap: () => context.go(AppRoutes.settingsPath),
        ),
        _DrawerDestination(
          label: 'Profile',
          icon: Icons.person_outline,
          onTap: () => context.go(AppRoutes.profilePath),
        ),
      ],
    );
  }
}

class _DrawerDestination extends StatelessWidget {
  const _DrawerDestination({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        onTap: () {
          Navigator.of(context).pop();
          onTap();
        },
      ),
    );
  }
}
