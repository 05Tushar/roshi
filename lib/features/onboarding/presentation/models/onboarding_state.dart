import '../../../../core/domain/models/injury_restriction_model.dart';
import '../../../../core/domain/models/user_profile_model.dart';

enum OnboardingStep {
  basicInfo,
  bodyMetrics,
  trainingPreferences,
  equipment,
  restrictions,
  aiPrompt,
  summary,
}

extension OnboardingStepMetadata on OnboardingStep {
  String get title {
    switch (this) {
      case OnboardingStep.basicInfo:
        return 'Who are you?';
      case OnboardingStep.bodyMetrics:
        return 'Body metrics';
      case OnboardingStep.trainingPreferences:
        return 'Training preferences';
      case OnboardingStep.equipment:
        return 'Equipment access';
      case OnboardingStep.restrictions:
        return 'Injuries and restrictions';
      case OnboardingStep.aiPrompt:
        return 'AI coach setup';
      case OnboardingStep.summary:
        return 'Review your profile';
    }
  }

  String get subtitle {
    switch (this) {
      case OnboardingStep.basicInfo:
        return 'Tell Roshi the basics so we can personalize your plan.';
      case OnboardingStep.bodyMetrics:
        return 'These details help make recommendations realistic.';
      case OnboardingStep.trainingPreferences:
        return 'Define your goals and how you like to train.';
      case OnboardingStep.equipment:
        return 'Roshi adapts recommendations to what you have access to.';
      case OnboardingStep.restrictions:
        return 'Share anything that should be avoided or modified.';
      case OnboardingStep.aiPrompt:
        return 'Optional context for your AI coaching style.';
      case OnboardingStep.summary:
        return 'Confirm everything before finishing setup.';
    }
  }
}

class OnboardingRestrictionInput {
  const OnboardingRestrictionInput({
    required this.id,
    required this.bodyRegion,
    required this.restrictionType,
    required this.severity,
    this.notes,
  });

  final String id;
  final String bodyRegion;
  final RestrictionType restrictionType;
  final RestrictionSeverity severity;
  final String? notes;

  OnboardingRestrictionInput copyWith({
    String? id,
    String? bodyRegion,
    RestrictionType? restrictionType,
    RestrictionSeverity? severity,
    String? notes,
  }) {
    return OnboardingRestrictionInput(
      id: id ?? this.id,
      bodyRegion: bodyRegion ?? this.bodyRegion,
      restrictionType: restrictionType ?? this.restrictionType,
      severity: severity ?? this.severity,
      notes: notes ?? this.notes,
    );
  }
}

class OnboardingDraft {
  const OnboardingDraft({
    required this.name,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.primaryGoal,
    required this.preferredTrainingStyle,
    required this.typicalWorkoutDurationMinutes,
    required this.equipmentAccess,
    required this.restrictions,
    required this.aiSetupPrompt,
    this.sex,
    this.trainingExperience,
    this.profileId,
    this.goalPreferencesId,
  });

  factory OnboardingDraft.initial() {
    return const OnboardingDraft(
      name: '',
      age: '',
      heightCm: '',
      weightKg: '',
      primaryGoal: '',
      preferredTrainingStyle: '',
      typicalWorkoutDurationMinutes: '',
      equipmentAccess: <String>[],
      restrictions: <OnboardingRestrictionInput>[],
      aiSetupPrompt: '',
    );
  }

  final String name;
  final String age;
  final String heightCm;
  final String weightKg;
  final String primaryGoal;
  final String preferredTrainingStyle;
  final String typicalWorkoutDurationMinutes;
  final List<String> equipmentAccess;
  final List<OnboardingRestrictionInput> restrictions;
  final String aiSetupPrompt;
  final BiologicalSex? sex;
  final TrainingExperienceLevel? trainingExperience;
  final String? profileId;
  final String? goalPreferencesId;

  OnboardingDraft copyWith({
    String? name,
    String? age,
    String? heightCm,
    String? weightKg,
    String? primaryGoal,
    String? preferredTrainingStyle,
    String? typicalWorkoutDurationMinutes,
    List<String>? equipmentAccess,
    List<OnboardingRestrictionInput>? restrictions,
    String? aiSetupPrompt,
    BiologicalSex? sex,
    TrainingExperienceLevel? trainingExperience,
    String? profileId,
    String? goalPreferencesId,
  }) {
    return OnboardingDraft(
      name: name ?? this.name,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      preferredTrainingStyle:
          preferredTrainingStyle ?? this.preferredTrainingStyle,
      typicalWorkoutDurationMinutes:
          typicalWorkoutDurationMinutes ?? this.typicalWorkoutDurationMinutes,
      equipmentAccess: equipmentAccess ?? this.equipmentAccess,
      restrictions: restrictions ?? this.restrictions,
      aiSetupPrompt: aiSetupPrompt ?? this.aiSetupPrompt,
      sex: sex ?? this.sex,
      trainingExperience: trainingExperience ?? this.trainingExperience,
      profileId: profileId ?? this.profileId,
      goalPreferencesId: goalPreferencesId ?? this.goalPreferencesId,
    );
  }
}

class OnboardingState {
  const OnboardingState({
    required this.currentStep,
    required this.isLoading,
    required this.isSaving,
    required this.isEditMode,
    required this.draft,
    this.inlineError,
  });

  factory OnboardingState.initial({required bool isEditMode}) {
    return OnboardingState(
      currentStep: OnboardingStep.basicInfo,
      isLoading: true,
      isSaving: false,
      isEditMode: isEditMode,
      draft: OnboardingDraft.initial(),
    );
  }

  final OnboardingStep currentStep;
  final bool isLoading;
  final bool isSaving;
  final bool isEditMode;
  final OnboardingDraft draft;
  final String? inlineError;

  int get currentStepIndex => OnboardingStep.values.indexOf(currentStep);
  int get totalSteps => OnboardingStep.values.length;
  bool get isLastStep => currentStep == OnboardingStep.summary;
  bool get isFirstStep => currentStep == OnboardingStep.basicInfo;

  OnboardingState copyWith({
    OnboardingStep? currentStep,
    bool? isLoading,
    bool? isSaving,
    bool? isEditMode,
    OnboardingDraft? draft,
    String? inlineError,
    bool clearInlineError = false,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isEditMode: isEditMode ?? this.isEditMode,
      draft: draft ?? this.draft,
      inlineError: clearInlineError ? null : (inlineError ?? this.inlineError),
    );
  }
}
