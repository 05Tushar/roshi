import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'Progress',
      showBottomNav: true,
      body: FeaturePlaceholderView(
        title: 'Progress Dashboard',
        description:
            'Visualize consistency, volume progression, and estimated readiness trends from workouts plus integration data.',
      ),
    );
  }
}
