import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/feature_placeholder_view.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class AiCoachChatScreen extends StatelessWidget {
  const AiCoachChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const RoshiScaffold(
      title: 'AI Coach Chat',
      body: FeaturePlaceholderView(
        title: 'Coach Follow-up Chat',
        description:
            'Ask follow-up questions about form, substitutions, progression, and recovery. Works without backend using user-provided API key.',
      ),
    );
  }
}
