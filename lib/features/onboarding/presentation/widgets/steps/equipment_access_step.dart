import 'package:flutter/material.dart';

import '../../models/onboarding_options.dart';
import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class EquipmentAccessStep extends StatelessWidget {
  const EquipmentAccessStep({
    required this.draft,
    required this.onEquipmentToggled,
    super.key,
  });

  final OnboardingDraft draft;
  final ValueChanged<String> onEquipmentToggled;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Equipment access',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Pick all that apply. Recommendations will adapt automatically.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: OnboardingOptions.equipmentAccess
                .map(
                  (equipment) => FilterChip(
                    label: Text(equipment),
                    selected: draft.equipmentAccess.contains(equipment),
                    onSelected: (_) => onEquipmentToggled(equipment),
                  ),
                )
                .toList(growable: false),
          ),
        ],
      ),
    );
  }
}
