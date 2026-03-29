import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../config/app_routes.dart';

class RoshiBottomNavBar extends StatelessWidget {
  const RoshiBottomNavBar({
    required this.currentPath,
    super.key,
  });

  final String currentPath;

  int _resolveIndex() {
    if (currentPath == AppRoutes.historyPath) return 1;
    if (currentPath == AppRoutes.progressPath) return 2;
    if (currentPath == AppRoutes.settingsPath) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <String>[
      AppRoutes.homePath,
      AppRoutes.historyPath,
      AppRoutes.progressPath,
      AppRoutes.settingsPath,
    ];

    return NavigationBar(
      selectedIndex: _resolveIndex(),
      onDestinationSelected: (index) {
        final target = index >= 0 && index < destinations.length
            ? destinations[index]
            : AppRoutes.homePath;
        context.go(target);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.today_outlined),
          selectedIcon: Icon(Icons.today),
          label: 'Today',
        ),
        NavigationDestination(
          icon: Icon(Icons.history_outlined),
          selectedIcon: Icon(Icons.history),
          label: 'History',
        ),
        NavigationDestination(
          icon: Icon(Icons.show_chart_outlined),
          selectedIcon: Icon(Icons.show_chart),
          label: 'Progress',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}
