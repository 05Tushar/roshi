import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'Workout History',
      showBottomNav: true,
      body: FeaturePlaceholderView(
        title: 'History',
        description:
            'Browse completed workouts, rest days, and recommendation acceptance over time from local data.',
      ),
    );
  }
}
