import 'package:flutter/material.dart';

import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class AiPromptStep extends StatelessWidget {
  const AiPromptStep({
    required this.draft,
    required this.onPromptChanged,
    super.key,
    this.keyManagementSection,
  });

  final OnboardingDraft draft;
  final ValueChanged<String> onPromptChanged;
  final Widget? keyManagementSection;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'AI setup prompt',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Optional: guide your AI coach tone and constraints. Example: "Keep plans efficient, joint-friendly, and gym realistic."',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: draft.aiSetupPrompt,
            onChanged: onPromptChanged,
            maxLines: 6,
            minLines: 4,
            maxLength: 600,
            decoration: const InputDecoration(
              hintText: 'Tell Roshi how you prefer coaching guidance...',
            ),
          ),
          if (keyManagementSection != null) ...[
            const SizedBox(height: 16),
            keyManagementSection!,
          ],
        ],
      ),
    );
  }
}
