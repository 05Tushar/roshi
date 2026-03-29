import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../../../../core/ui/widgets/roshi_section_card.dart';

class TodayHomeScreen extends StatelessWidget {
  const TodayHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RoshiScaffold(
      title: 'Roshi - Today',
      showBottomNav: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const RoshiSectionCard(
            title: 'Today at a glance',
            subtitle: 'Local-first MVP: no cloud required.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('- Last workout: Upper Body (2 days ago)'),
                SizedBox(height: 6),
                Text('- Readiness score: Placeholder'),
                SizedBox(height: 6),
                Text('- AI recommendation: Available once key is added'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RoshiSectionCard(
            title: 'Quick actions',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickActionChip(
                  label: 'Log Workout',
                  onTap: () => context.go(AppRoutes.workoutLoggerPath),
                ),
                _QuickActionChip(
                  label: 'View Recommendation',
                  onTap: () => context.go(AppRoutes.recommendationDetailsPath),
                ),
                _QuickActionChip(
                  label: 'Chat with Coach',
                  onTap: () => context.go(AppRoutes.aiCoachChatPath),
                ),
                _QuickActionChip(
                  label: 'Connect Health Data',
                  onTap: () => context.go(AppRoutes.integrationsPath),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      avatar: const Icon(Icons.arrow_forward, size: 18),
    );
  }
}
