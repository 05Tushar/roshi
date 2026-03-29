import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'roshi_bottom_nav_bar.dart';
import 'roshi_navigation_drawer.dart';

class RoshiScaffold extends StatelessWidget {
  const RoshiScaffold({
    required this.title,
    required this.body,
    super.key,
    this.actions,
    this.floatingActionButton,
    this.showBottomNav = false,
    this.showDrawer = true,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final FloatingActionButton? floatingActionButton;
  final bool showBottomNav;
  final bool showDrawer;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;

    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      drawer: showDrawer ? const RoshiNavigationDrawer() : null,
      body: SafeArea(child: body),
      bottomNavigationBar:
          showBottomNav ? RoshiBottomNavBar(currentPath: path) : null,
      floatingActionButton: floatingActionButton,
    );
  }
}
