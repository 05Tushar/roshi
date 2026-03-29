import 'package:flutter/material.dart';

import '../../../../../core/domain/models/user_profile_model.dart';
import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class BodyMetricsStep extends StatelessWidget {
  const BodyMetricsStep({
    required this.draft,
    required this.onSexChanged,
    required this.onHeightChanged,
    required this.onWeightChanged,
    super.key,
  });

  final OnboardingDraft draft;
  final ValueChanged<BiologicalSex?> onSexChanged;
  final ValueChanged<String> onHeightChanged;
  final ValueChanged<String> onWeightChanged;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Body metrics',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(
            'Sex',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SegmentedButton<BiologicalSex>(
            segments: const [
              ButtonSegment(value: BiologicalSex.male, label: Text('Male')),
              ButtonSegment(value: BiologicalSex.female, label: Text('Female')),
              ButtonSegment(
                value: BiologicalSex.nonBinary,
                label: Text('Non-binary'),
              ),
              ButtonSegment(
                value: BiologicalSex.undisclosed,
                label: Text('Undisclosed'),
              ),
            ],
            selected: draft.sex == null
                ? const <BiologicalSex>{}
                : <BiologicalSex>{draft.sex!},
            onSelectionChanged: (selected) {
              onSexChanged(selected.isEmpty ? null : selected.first);
            },
            showSelectedIcon: false,
            emptySelectionAllowed: true,
            multiSelectionEnabled: false,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: draft.heightCm,
            onChanged: onHeightChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Height (cm)',
              hintText: 'e.g. 172',
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: draft.weightKg,
            onChanged: onWeightChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Weight (kg)',
              hintText: 'e.g. 71.5',
            ),
          ),
        ],
      ),
    );
  }
}
