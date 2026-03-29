import 'package:flutter/material.dart';

import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class SummaryStep extends StatelessWidget {
  const SummaryStep({
    required this.draft,
    super.key,
  });

  final OnboardingDraft draft;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Summary',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _SummaryRow(label: 'Name', value: draft.name),
          _SummaryRow(label: 'Age', value: draft.age),
          _SummaryRow(
            label: 'Sex',
            value: draft.sex == null ? '-' : _titleCase(draft.sex!.name),
          ),
          _SummaryRow(label: 'Height', value: '${draft.heightCm} cm'),
          _SummaryRow(label: 'Weight', value: '${draft.weightKg} kg'),
          _SummaryRow(
            label: 'Experience',
            value: draft.trainingExperience == null
                ? '-'
                : _titleCase(draft.trainingExperience!.name),
          ),
          _SummaryRow(label: 'Primary goal', value: draft.primaryGoal),
          _SummaryRow(
            label: 'Training style',
            value: draft.preferredTrainingStyle,
          ),
          _SummaryRow(
            label: 'Typical duration',
            value: '${draft.typicalWorkoutDurationMinutes} minutes',
          ),
          _SummaryRow(
            label: 'Equipment',
            value: draft.equipmentAccess.join(', '),
          ),
          _SummaryRow(
            label: 'Restrictions',
            value: draft.restrictions.isEmpty
                ? 'None'
                : draft.restrictions
                    .map((item) =>
                        '${item.bodyRegion} (${_titleCase(item.severity.name)})')
                    .join(', '),
          ),
          _SummaryRow(
            label: 'AI setup prompt',
            value: draft.aiSetupPrompt.trim().isEmpty
                ? 'Not provided'
                : draft.aiSetupPrompt.trim(),
            multiline: true,
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              'Looks good? Tap Finish to save locally and start using Roshi.',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _titleCase(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.multiline = false,
  });

  final String label;
  final String value;
  final bool multiline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 2),
          Text(
            value.isEmpty ? '-' : value,
            maxLines: multiline ? 4 : 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
