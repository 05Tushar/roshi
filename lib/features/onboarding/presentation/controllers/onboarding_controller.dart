import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/data/providers/repository_providers.dart';
import '../../../../core/domain/models/injury_restriction_model.dart';
import '../../../../core/domain/models/user_goal_preferences_model.dart';
import '../../../../core/domain/models/user_profile_model.dart';
import '../../../../core/domain/repositories/user_profile_repository.dart';
import '../models/onboarding_state.dart';

final onboardingControllerProvider = StateNotifierProvider.autoDispose
    .family<OnboardingController, OnboardingState, bool>((ref, isEditMode) {
  final controller = OnboardingController(
    repository: ref.watch(userProfileRepositoryProvider),
    uuid: const Uuid(),
    isEditMode: isEditMode,
  );
  controller.initialize();
  return controller;
});

class OnboardingController extends StateNotifier<OnboardingState> {
  OnboardingController({
    required UserProfileRepository repository,
    required Uuid uuid,
    required bool isEditMode,
  })  : _repository = repository,
        _uuid = uuid,
        super(OnboardingState.initial(isEditMode: isEditMode));

  final UserProfileRepository _repository;
  final Uuid _uuid;

  Future<void> initialize() async {
    const userId = AppConstants.primaryUserId;

    final profile = await _repository.getUserProfile(userId);
    final goals = await _repository.getGoalPreferences(userId);
    final restrictions = await _repository.getInjuriesAndRestrictions(userId);

    if (profile == null && goals == null && restrictions.isEmpty) {
      state = state.copyWith(isLoading: false, clearInlineError: true);
      return;
    }

    final draft = state.draft.copyWith(
      profileId: userId,
      goalPreferencesId: goals?.id,
      name: profile?.displayName ?? '',
      age: profile?.age?.toString() ?? '',
      sex: profile?.biologicalSex,
      heightCm: profile?.heightCm?.toStringAsFixed(1) ?? '',
      weightKg: profile?.weightKg?.toStringAsFixed(1) ?? '',
      trainingExperience: profile?.trainingExperience,
      primaryGoal: goals?.primaryGoal ?? '',
      preferredTrainingStyle: goals?.preferredSplit ?? '',
      typicalWorkoutDurationMinutes:
          goals?.preferredSessionMinutes.toString() ?? '',
      equipmentAccess: goals?.equipmentAccess ?? const <String>[],
      restrictions: restrictions
          .where((item) => item.isActive)
          .map(
            (item) => OnboardingRestrictionInput(
              id: item.id,
              bodyRegion: item.bodyRegion,
              restrictionType: item.restrictionType,
              severity: item.severity,
              notes: item.notes,
            ),
          )
          .toList(growable: false),
      aiSetupPrompt: goals?.aiSetupPrompt ?? '',
    );

    state = state.copyWith(
      isLoading: false,
      draft: draft,
      clearInlineError: true,
    );
  }

  void updateName(String value) {
    _updateDraft(state.draft.copyWith(name: value));
  }

  void updateAge(String value) {
    _updateDraft(state.draft.copyWith(age: value));
  }

  void updateSex(BiologicalSex? value) {
    _updateDraft(state.draft.copyWith(sex: value));
  }

  void updateHeightCm(String value) {
    _updateDraft(state.draft.copyWith(heightCm: value));
  }

  void updateWeightKg(String value) {
    _updateDraft(state.draft.copyWith(weightKg: value));
  }

  void updateTrainingExperience(TrainingExperienceLevel? value) {
    _updateDraft(state.draft.copyWith(trainingExperience: value));
  }

  void updatePrimaryGoal(String value) {
    _updateDraft(state.draft.copyWith(primaryGoal: value));
  }

  void updatePreferredTrainingStyle(String value) {
    _updateDraft(state.draft.copyWith(preferredTrainingStyle: value));
  }

  void updateTypicalWorkoutDuration(String value) {
    _updateDraft(state.draft.copyWith(typicalWorkoutDurationMinutes: value));
  }

  void toggleEquipmentAccess(String equipment) {
    final current = state.draft.equipmentAccess.toSet();
    if (current.contains(equipment)) {
      current.remove(equipment);
    } else {
      current.add(equipment);
    }
    _updateDraft(state.draft.copyWith(equipmentAccess: current.toList()));
  }

  void upsertRestriction(OnboardingRestrictionInput restriction) {
    final normalized = restriction.copyWith(
      id: restriction.id.isEmpty ? _uuid.v4() : restriction.id,
      bodyRegion: restriction.bodyRegion.trim(),
      notes: restriction.notes?.trim(),
    );

    final items = state.draft.restrictions.toList();
    final index = items.indexWhere((item) => item.id == normalized.id);
    if (index == -1) {
      items.add(normalized);
    } else {
      items[index] = normalized;
    }

    _updateDraft(state.draft.copyWith(restrictions: items));
  }

  void removeRestriction(String id) {
    final items = state.draft.restrictions
        .where((item) => item.id != id)
        .toList(growable: false);
    _updateDraft(state.draft.copyWith(restrictions: items));
  }

  void updateAiSetupPrompt(String value) {
    _updateDraft(state.draft.copyWith(aiSetupPrompt: value));
  }

  bool nextStep() {
    final validationError = _validateStep(state.currentStep);
    if (validationError != null) {
      state = state.copyWith(inlineError: validationError);
      return false;
    }

    final nextIndex = state.currentStepIndex + 1;
    if (nextIndex >= OnboardingStep.values.length) {
      return true;
    }

    state = state.copyWith(
      currentStep: OnboardingStep.values[nextIndex],
      clearInlineError: true,
    );
    return true;
  }

  void previousStep() {
    if (state.isFirstStep) return;

    final previousIndex = state.currentStepIndex - 1;
    state = state.copyWith(
      currentStep: OnboardingStep.values[previousIndex],
      clearInlineError: true,
    );
  }

  Future<bool> submit() async {
    for (final step in OnboardingStep.values) {
      final validationError = _validateStep(step);
      if (validationError != null) {
        state = state.copyWith(currentStep: step, inlineError: validationError);
        return false;
      }
    }

    state = state.copyWith(isSaving: true, clearInlineError: true);

    final now = DateTime.now();
    const userId = AppConstants.primaryUserId;
    final existingProfile = await _repository.getUserProfile(userId);
    final existingGoals = await _repository.getGoalPreferences(userId);

    final profile = UserProfileModel(
      id: userId,
      displayName: state.draft.name.trim(),
      age: int.tryParse(state.draft.age.trim()),
      heightCm: double.tryParse(state.draft.heightCm.trim()),
      weightKg: double.tryParse(state.draft.weightKg.trim()),
      biologicalSex: state.draft.sex,
      trainingExperience: state.draft.trainingExperience,
      createdAt: existingProfile?.createdAt ?? now,
      updatedAt: now,
    );

    final preferences = UserGoalPreferencesModel(
      id: state.draft.goalPreferencesId ?? existingGoals?.id ?? _uuid.v4(),
      userProfileId: userId,
      primaryGoal: state.draft.primaryGoal.trim(),
      targetWorkoutsPerWeek: 4,
      preferredSessionMinutes:
          int.parse(state.draft.typicalWorkoutDurationMinutes.trim()),
      preferredSplit: state.draft.preferredTrainingStyle.trim(),
      aiSetupPrompt: state.draft.aiSetupPrompt.trim().isEmpty
          ? null
          : state.draft.aiSetupPrompt.trim(),
      equipmentAccess: state.draft.equipmentAccess,
      notes: null,
      createdAt: existingGoals?.createdAt ?? now,
      updatedAt: now,
    );

    await _repository.upsertUserProfile(profile);
    await _repository.upsertGoalPreferences(preferences);

    final existingRestrictions =
        await _repository.getInjuriesAndRestrictions(userId);
    final activeRestrictionIds =
        state.draft.restrictions.map((item) => item.id).toSet();

    for (final existing in existingRestrictions) {
      if (existing.isActive && !activeRestrictionIds.contains(existing.id)) {
        await _repository.setRestrictionInactive(
          restrictionId: existing.id,
          endedAt: now,
        );
      }
    }

    for (final restriction in state.draft.restrictions) {
      final matchingExisting = existingRestrictions
          .where((item) => item.id == restriction.id)
          .firstOrNull;

      await _repository.upsertInjuryOrRestriction(
        InjuryRestrictionModel(
          id: restriction.id,
          userProfileId: userId,
          bodyRegion: restriction.bodyRegion,
          restrictionType: restriction.restrictionType,
          severity: restriction.severity,
          notes: restriction.notes,
          isActive: true,
          startedAt: matchingExisting?.startedAt ?? now,
          endedAt: null,
          createdAt: matchingExisting?.createdAt ?? now,
          updatedAt: now,
        ),
      );
    }

    state = state.copyWith(isSaving: false, clearInlineError: true);
    return true;
  }

  void _updateDraft(OnboardingDraft draft) {
    state = state.copyWith(draft: draft, clearInlineError: true);
  }

  String? _validateStep(OnboardingStep step) {
    final draft = state.draft;

    switch (step) {
      case OnboardingStep.basicInfo:
        final name = draft.name.trim();
        final age = int.tryParse(draft.age.trim());
        if (name.isEmpty) {
          return 'Please enter your name or nickname.';
        }
        if (age == null || age < 13 || age > 100) {
          return 'Enter a valid age between 13 and 100.';
        }
        return null;
      case OnboardingStep.bodyMetrics:
        final height = double.tryParse(draft.heightCm.trim());
        final weight = double.tryParse(draft.weightKg.trim());
        if (draft.sex == null) {
          return 'Please choose sex.';
        }
        if (height == null || height < 80 || height > 250) {
          return 'Enter a valid height in cm (80 - 250).';
        }
        if (weight == null || weight < 25 || weight > 300) {
          return 'Enter a valid weight in kg (25 - 300).';
        }
        return null;
      case OnboardingStep.trainingPreferences:
        final duration =
            int.tryParse(draft.typicalWorkoutDurationMinutes.trim());
        if (draft.trainingExperience == null) {
          return 'Select your training experience.';
        }
        if (draft.primaryGoal.trim().isEmpty) {
          return 'Select a primary goal.';
        }
        if (draft.preferredTrainingStyle.trim().isEmpty) {
          return 'Select your preferred training style.';
        }
        if (duration == null || duration < 20 || duration > 180) {
          return 'Enter a typical workout duration between 20 and 180 minutes.';
        }
        return null;
      case OnboardingStep.equipment:
        if (draft.equipmentAccess.isEmpty) {
          return 'Select at least one equipment option.';
        }
        return null;
      case OnboardingStep.restrictions:
        return null;
      case OnboardingStep.aiPrompt:
        if (draft.aiSetupPrompt.length > 600) {
          return 'AI setup prompt should be at most 600 characters.';
        }
        return null;
      case OnboardingStep.summary:
        return null;
    }
  }
}

extension _FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
