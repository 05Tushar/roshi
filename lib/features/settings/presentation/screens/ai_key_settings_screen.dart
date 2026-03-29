import 'package:flutter/material.dart';

import '../../../../core/ai/presentation/widgets/ai_key_management_card.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class AiKeySettingsScreen extends StatelessWidget {
  const AiKeySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RoshiScaffold(
      title: 'AI API Key',
      showBottomNav: false,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          AiKeyManagementCard(),
        ],
      ),
    );
  }
}
