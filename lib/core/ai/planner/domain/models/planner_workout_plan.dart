class PlannerExerciseItem {
  const PlannerExerciseItem({
    required this.name,
    required this.sets,
    required this.reps,
    this.rpe,
    this.restSeconds,
    this.notes,
  });

  final String name;
  final int sets;
  final String reps;
  final double? rpe;
  final int? restSeconds;
  final String? notes;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sets': sets,
      'reps': reps,
      'rpe': rpe,
      'restSeconds': restSeconds,
      'notes': notes,
    };
  }
}

class PlannerSubstitutionItem {
  const PlannerSubstitutionItem({
    required this.exercise,
    required this.alternatives,
    this.reason,
  });

  final String exercise;
  final List<String> alternatives;
  final String? reason;

  Map<String, dynamic> toJson() {
    return {
      'exercise': exercise,
      'alternatives': alternatives,
      'reason': reason,
    };
  }
}

class PlannerWorkoutPlan {
  const PlannerWorkoutPlan({
    required this.decision,
    required this.sessionName,
    required this.rationaleGoalAlignment,
    required this.durationMinutes,
    required this.intensity,
    required this.readinessInterpretation,
    required this.exercises,
    required this.substitutions,
    required this.warnings,
    required this.reasoning,
    required this.confidence,
  });

  final String decision;
  final String sessionName;
  final String rationaleGoalAlignment;
  final int durationMinutes;
  final String intensity;
  final String readinessInterpretation;
  final List<PlannerExerciseItem> exercises;
  final List<PlannerSubstitutionItem> substitutions;
  final List<String> warnings;
  final String reasoning;
  final double confidence;

  Map<String, dynamic> toJson() {
    return {
      'decision': decision,
      'sessionName': sessionName,
      'rationaleGoalAlignment': rationaleGoalAlignment,
      'durationMinutes': durationMinutes,
      'intensity': intensity,
      'readinessInterpretation': readinessInterpretation,
      'exercises':
          exercises.map((item) => item.toJson()).toList(growable: false),
      'substitutions':
          substitutions.map((item) => item.toJson()).toList(growable: false),
      'warnings': warnings,
      'reasoning': reasoning,
      'confidence': confidence,
    };
  }
}
