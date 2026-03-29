import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../providers/app_settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);

    return RoshiScaffold(
      title: 'Settings',
      showBottomNav: true,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('Profile'),
              subtitle: const Text(
                'View and edit onboarding details, goals, and restrictions.',
              ),
              trailing: const Icon(Icons.person_outline),
              onTap: () => context.go(AppRoutes.profilePath),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('AI API Key'),
              subtitle: const Text(
                'Save, replace, test, or delete your Gemini key securely.',
              ),
              trailing: const Icon(Icons.key_outlined),
              onTap: () => context.go(AppRoutes.aiKeySettingsPath),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  _ThemeModeTile(
                    label: 'System',
                    selected: settings.themeMode == ThemeMode.system,
                    onTap: () => _setThemeMode(ref, ThemeMode.system),
                  ),
                  _ThemeModeTile(
                    label: 'Light',
                    selected: settings.themeMode == ThemeMode.light,
                    onTap: () => _setThemeMode(ref, ThemeMode.light),
                  ),
                  _ThemeModeTile(
                    label: 'Dark',
                    selected: settings.themeMode == ThemeMode.dark,
                    onTap: () => _setThemeMode(ref, ThemeMode.dark),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              title: Text('About Roshi'),
              subtitle: Text(
                'Android-first, local-first MVP with Riverpod and Material 3.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _setThemeMode(WidgetRef ref, ThemeMode mode) {
    ref.read(appSettingsProvider.notifier).setThemeMode(mode);
  }
}

class _ThemeModeTile extends StatelessWidget {
  const _ThemeModeTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
      ),
      onTap: onTap,
    );
  }
}
