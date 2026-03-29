import 'package:flutter/material.dart';

import '../../../../core/ai/presentation/widgets/ai_key_management_card.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';

class IntegrationsScreen extends StatelessWidget {
  const IntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RoshiScaffold(
      title: 'Integrations',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Health Connect (Android)',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Permission and sync UI will be added here for Android health data import.',
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12),
          AiKeyManagementCard(
            title: 'Gemini API key',
            subtitle:
                'Manage your key securely. Roshi works without key, but AI recommendations require it.',
          ),
        ],
      ),
    );
  }
}
