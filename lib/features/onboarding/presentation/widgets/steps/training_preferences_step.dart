import 'package:flutter/material.dart';

import '../../../../../core/domain/models/user_profile_model.dart';
import '../../models/onboarding_options.dart';
import '../../models/onboarding_state.dart';
import '../onboarding_step_shell.dart';

class TrainingPreferencesStep extends StatelessWidget {
  const TrainingPreferencesStep({
    required this.draft,
    required this.onExperienceChanged,
    required this.onPrimaryGoalChanged,
    required this.onTrainingStyleChanged,
    required this.onDurationChanged,
    super.key,
  });

  final OnboardingDraft draft;
  final ValueChanged<TrainingExperienceLevel?> onExperienceChanged;
  final ValueChanged<String> onPrimaryGoalChanged;
  final ValueChanged<String> onTrainingStyleChanged;
  final ValueChanged<String> onDurationChanged;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Training preferences',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(
            'Experience level',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SegmentedButton<TrainingExperienceLevel>(
            segments: const [
              ButtonSegment(
                value: TrainingExperienceLevel.beginner,
                label: Text('Beginner'),
              ),
              ButtonSegment(
                value: TrainingExperienceLevel.intermediate,
                label: Text('Intermediate'),
              ),
              ButtonSegment(
                value: TrainingExperienceLevel.advanced,
                label: Text('Advanced'),
              ),
            ],
            selected: draft.trainingExperience == null
                ? const <TrainingExperienceLevel>{}
                : <TrainingExperienceLevel>{draft.trainingExperience!},
            onSelectionChanged: (selected) {
              onExperienceChanged(selected.isEmpty ? null : selected.first);
            },
            showSelectedIcon: false,
            emptySelectionAllowed: true,
            multiSelectionEnabled: false,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: draft.primaryGoal.isEmpty ? null : draft.primaryGoal,
            items: OnboardingOptions.primaryGoals
                .map(
                  (goal) => DropdownMenuItem<String>(
                    value: goal,
                    child: Text(goal),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) => onPrimaryGoalChanged(value ?? ''),
            decoration: const InputDecoration(
              labelText: 'Primary goal',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: draft.preferredTrainingStyle.isEmpty
                ? null
                : draft.preferredTrainingStyle,
            items: OnboardingOptions.trainingStyles
                .map(
                  (style) => DropdownMenuItem<String>(
                    value: style,
                    child: Text(style),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) => onTrainingStyleChanged(value ?? ''),
            decoration: const InputDecoration(
              labelText: 'Preferred training style',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue:
                int.tryParse(draft.typicalWorkoutDurationMinutes.trim()),
            items: OnboardingOptions.typicalDurationsMinutes
                .map(
                  (minutes) => DropdownMenuItem<int>(
                    value: minutes,
                    child: Text('$minutes minutes'),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) => onDurationChanged(value?.toString() ?? ''),
            decoration: const InputDecoration(
              labelText: 'Typical workout duration',
            ),
          ),
        ],
      ),
    );
  }
}
