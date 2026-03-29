import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class WorkoutLoggerScreen extends StatelessWidget {
  const WorkoutLoggerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'Workout Logger',
      body: FeaturePlaceholderView(
        title: 'Workout Logging',
        description:
            'Capture workout type, sets, reps, load, RPE, and notes. Data persists to local database first.',
      ),
    );
  }
}
