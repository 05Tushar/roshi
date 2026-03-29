import 'package:flutter/material.dart';

import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class BasicInfoStep extends StatelessWidget {
  const BasicInfoStep({
    required this.draft,
    required this.onNameChanged,
    required this.onAgeChanged,
    super.key,
  });

  final OnboardingDraft draft;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onAgeChanged;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Basics',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: draft.name,
            onChanged: onNameChanged,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Name or nickname',
              hintText: 'e.g. Alex',
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: draft.age,
            onChanged: onAgeChanged,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Age',
              hintText: 'e.g. 28',
            ),
          ),
        ],
      ),
    );
  }
}
