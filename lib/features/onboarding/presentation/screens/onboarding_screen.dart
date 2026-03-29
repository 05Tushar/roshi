import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ai/presentation/widgets/ai_key_management_card.dart';
import '../../../../core/config/app_routes.dart';
import '../../../settings/presentation/providers/app_settings_provider.dart';
import '../controllers/onboarding_controller.dart';
import '../models/onboarding_state.dart';
import '../widgets/steps/ai_prompt_step.dart';
import '../widgets/steps/basic_info_step.dart';
import '../widgets/steps/body_metrics_step.dart';
import '../widgets/steps/equipment_access_step.dart';
import '../widgets/steps/restrictions_step.dart';
import '../widgets/steps/summary_step.dart';
import '../widgets/steps/training_preferences_step.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({
    super.key,
    this.isEditMode = false,
  });

  final bool isEditMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingControllerProvider(isEditMode));
    final controller =
        ref.read(onboardingControllerProvider(isEditMode).notifier);

    return Scaffold(
      appBar:
          AppBar(title: Text(isEditMode ? 'Edit Profile' : 'Welcome to Roshi')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceContainerLowest,
            ],
          ),
        ),
        child: SafeArea(
          child: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : _OnboardingContent(
                  state: state,
                  controller: controller,
                  onFinish: () async {
                    final success = await controller.submit();
                    if (!success || !context.mounted) return;

                    ref.read(appSettingsProvider.notifier).completeOnboarding();
                    context.go(AppRoutes.homePath);
                  },
                ),
        ),
      ),
    );
  }
}

class _OnboardingContent extends StatelessWidget {
  const _OnboardingContent({
    required this.state,
    required this.controller,
    required this.onFinish,
  });

  final OnboardingState state;
  final OnboardingController controller;
  final Future<void> Function() onFinish;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: _OnboardingHeader(state: state),
        ),
        if (state.inlineError != null)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              state.inlineError!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onErrorContainer,
              ),
            ),
          ),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Padding(
              key: ValueKey<OnboardingStep>(state.currentStep),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildStep(state, controller),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              if (!state.isFirstStep)
                OutlinedButton.icon(
                  onPressed: state.isSaving ? null : controller.previousStep,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back'),
                ),
              const Spacer(),
              FilledButton.icon(
                onPressed: state.isSaving
                    ? null
                    : () async {
                        if (state.isLastStep) {
                          await onFinish();
                          return;
                        }
                        controller.nextStep();
                      },
                icon: state.isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(
                        state.isLastStep
                            ? Icons.check_circle
                            : Icons.arrow_forward,
                      ),
                label: Text(state.isLastStep ? 'Finish setup' : 'Next'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep(OnboardingState state, OnboardingController controller) {
    switch (state.currentStep) {
      case OnboardingStep.basicInfo:
        return BasicInfoStep(
          draft: state.draft,
          onNameChanged: controller.updateName,
          onAgeChanged: controller.updateAge,
        );
      case OnboardingStep.bodyMetrics:
        return BodyMetricsStep(
          draft: state.draft,
          onSexChanged: controller.updateSex,
          onHeightChanged: controller.updateHeightCm,
          onWeightChanged: controller.updateWeightKg,
        );
      case OnboardingStep.trainingPreferences:
        return TrainingPreferencesStep(
          draft: state.draft,
          onExperienceChanged: controller.updateTrainingExperience,
          onPrimaryGoalChanged: controller.updatePrimaryGoal,
          onTrainingStyleChanged: controller.updatePreferredTrainingStyle,
          onDurationChanged: controller.updateTypicalWorkoutDuration,
        );
      case OnboardingStep.equipment:
        return EquipmentAccessStep(
          draft: state.draft,
          onEquipmentToggled: controller.toggleEquipmentAccess,
        );
      case OnboardingStep.restrictions:
        return RestrictionsStep(
          restrictions: state.draft.restrictions,
          onUpsertRestriction: controller.upsertRestriction,
          onRemoveRestriction: controller.removeRestriction,
        );
      case OnboardingStep.aiPrompt:
        return AiPromptStep(
          draft: state.draft,
          onPromptChanged: controller.updateAiSetupPrompt,
          keyManagementSection: const AiKeyManagementCard(
            compact: true,
            title: 'AI API key setup',
            subtitle:
                'Optional but recommended. Add your Gemini key now or later in Settings.',
          ),
        );
      case OnboardingStep.summary:
        return SummaryStep(draft: state.draft);
    }
  }
}

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.state});

  final OnboardingState state;

  @override
  Widget build(BuildContext context) {
    final stepNumber = state.currentStepIndex + 1;
    final totalSteps = state.totalSteps;
    final progress = stepNumber / totalSteps;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step $stepNumber of $totalSteps',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 6),
        Text(
          state.currentStep.title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          state.currentStep.subtitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            minHeight: 8,
            value: progress,
          ),
        ),
      ],
    );
  }
}
