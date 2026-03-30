import 'dart:convert';

import '../domain/models/ai_planner_error.dart';
import '../domain/models/planner_workout_plan.dart';
import 'json_extraction_utils.dart';

class PlannerResponseParser {
  const PlannerResponseParser();

  PlannerWorkoutPlan parse(String rawText) {
    final extracted = JsonExtractionUtils.extractJsonObject(rawText);
    if (extracted == null) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Model did not return a JSON object.',
      );
    }

    final decoded = jsonDecode(extracted);
    if (decoded is! Map<String, dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Planner response is not a JSON object.',
      );
    }

    return _fromJson(decoded);
  }

  String validationSchemaHint() {
    return '''
{
  "decision": "string",
  "sessionName": "string",
  "rationaleGoalAlignment": "string",
  "durationMinutes": 60,
  "intensity": "low|moderate|high",
  "readinessInterpretation": "string",
  "exercises": [
    {
      "name": "string",
      "sets": 3,
      "reps": "8-10",
      "rpe": 7.5,
      "restSeconds": 90,
      "notes": "optional"
    }
  ],
  "substitutions": [
    {
      "exercise": "string",
      "alternatives": ["string"],
      "reason": "optional"
    }
  ],
  "warnings": ["string"],
  "reasoning": "string",
  "confidence": 0.82
}
''';
  }

  PlannerWorkoutPlan _fromJson(Map<String, dynamic> json) {
    final decision = _requiredString(json, 'decision');
    final sessionName = _requiredString(json, 'sessionName');
    final rationaleGoalAlignment =
        _requiredString(json, 'rationaleGoalAlignment');
    final durationMinutes = _requiredInt(json, 'durationMinutes');
    final intensity = _requiredString(json, 'intensity');
    final readinessInterpretation =
        _requiredString(json, 'readinessInterpretation');
    final reasoning = _requiredString(json, 'reasoning');
    final confidence = _requiredDouble(json, 'confidence');

    if (durationMinutes < 10 || durationMinutes > 240) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'durationMinutes must be between 10 and 240.',
      );
    }

    if (confidence < 0 || confidence > 1) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'confidence must be between 0 and 1.',
      );
    }

    final exercisesRaw = json['exercises'];
    if (exercisesRaw is! List<dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'exercises must be an array.',
      );
    }
    final exercises = exercisesRaw
        .map((item) => _parseExercise(item))
        .toList(growable: false);

    final substitutionsRaw = json['substitutions'];
    if (substitutionsRaw is! List<dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'substitutions must be an array.',
      );
    }
    final substitutions = substitutionsRaw
        .map((item) => _parseSubstitution(item))
        .toList(growable: false);

    final warningsRaw = json['warnings'];
    if (warningsRaw is! List<dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'warnings must be an array of strings.',
      );
    }
    final warnings = warningsRaw
        .whereType<String>()
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList(growable: false);

    if (decision.toLowerCase() != 'rest' && exercises.isEmpty) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'exercises must not be empty unless decision is rest.',
      );
    }

    return PlannerWorkoutPlan(
      decision: decision,
      sessionName: sessionName,
      rationaleGoalAlignment: rationaleGoalAlignment,
      durationMinutes: durationMinutes,
      intensity: intensity,
      readinessInterpretation: readinessInterpretation,
      exercises: exercises,
      substitutions: substitutions,
      warnings: warnings,
      reasoning: reasoning,
      confidence: confidence,
    );
  }

  PlannerExerciseItem _parseExercise(Object? raw) {
    if (raw is! Map<String, dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Each exercise item must be a JSON object.',
      );
    }

    final name = _requiredString(raw, 'name');
    final sets = _requiredInt(raw, 'sets');
    final reps = _requiredString(raw, 'reps');
    final rpe = _optionalDouble(raw, 'rpe');
    final restSeconds = _optionalInt(raw, 'restSeconds');
    final notes = _optionalString(raw, 'notes');

    if (sets <= 0 || sets > 20) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Exercise sets must be between 1 and 20.',
      );
    }
    if (rpe != null && (rpe < 0 || rpe > 10)) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Exercise RPE must be between 0 and 10.',
      );
    }

    return PlannerExerciseItem(
      name: name,
      sets: sets,
      reps: reps,
      rpe: rpe,
      restSeconds: restSeconds,
      notes: notes,
    );
  }

  PlannerSubstitutionItem _parseSubstitution(Object? raw) {
    if (raw is! Map<String, dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'Each substitution must be a JSON object.',
      );
    }

    final exercise = _requiredString(raw, 'exercise');
    final alternativesRaw = raw['alternatives'];
    if (alternativesRaw is! List<dynamic>) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'substitution.alternatives must be an array.',
      );
    }
    final alternatives = alternativesRaw
        .whereType<String>()
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList(growable: false);
    if (alternatives.isEmpty) {
      throw const AiPlannerException(
        code: AiPlannerErrorCode.invalidResponse,
        message: 'substitution.alternatives must include at least one item.',
      );
    }
    final reason = _optionalString(raw, 'reason');

    return PlannerSubstitutionItem(
      exercise: exercise,
      alternatives: alternatives,
      reason: reason,
    );
  }

  String _requiredString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    throw AiPlannerException(
      code: AiPlannerErrorCode.invalidResponse,
      message: '$key must be a non-empty string.',
    );
  }

  String? _optionalString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) {
      return null;
    }
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    return null;
  }

  int _requiredInt(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    throw AiPlannerException(
      code: AiPlannerErrorCode.invalidResponse,
      message: '$key must be a number.',
    );
  }

  int? _optionalInt(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) {
      return null;
    }
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return null;
  }

  double _requiredDouble(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    throw AiPlannerException(
      code: AiPlannerErrorCode.invalidResponse,
      message: '$key must be a decimal number.',
    );
  }

  double? _optionalDouble(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) {
      return null;
    }
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    return null;
  }
}
