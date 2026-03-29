import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class RecommendationDetailsScreen extends StatelessWidget {
  const RecommendationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'Recommendation Details',
      body: FeaturePlaceholderView(
        title: 'Next Workout Recommendation',
        description:
            'This screen will render LLM structured JSON into a user-friendly workout plan (warmup, blocks, cooldown, rationale).',
      ),
    );
  }
}
