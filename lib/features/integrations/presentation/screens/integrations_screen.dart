import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class IntegrationsScreen extends StatelessWidget {
  const IntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'Integrations',
      body: FeaturePlaceholderView(
        title: 'Health Connect + API Key',
        description:
            'Manage Android Health Connect permissions and paste Gemini / Google AI Studio API key into secure local storage.',
      ),
    );
  }
}
