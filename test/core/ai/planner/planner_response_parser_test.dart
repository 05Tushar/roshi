import 'package:flutter_test/flutter_test.dart';
import 'package:roshi/core/ai/planner/data/json_extraction_utils.dart';
import 'package:roshi/core/ai/planner/data/planner_response_parser.dart';
import 'package:roshi/core/ai/planner/domain/models/ai_planner_error.dart';

void main() {
  group('JsonExtractionUtils', () {
    test('extracts JSON object from markdown code fence', () {
      const raw = '''
Here is the result:
```json
{"decision":"train","sessionName":"Upper"}
```
''';

      final extracted = JsonExtractionUtils.extractJsonObject(raw);
      expect(extracted, '{"decision":"train","sessionName":"Upper"}');
    });

    test('extracts first balanced object from surrounding text', () {
      const raw =
          'prefix text {"decision":"rest","sessionName":"Recovery"} trailing';
      final extracted = JsonExtractionUtils.extractJsonObject(raw);
      expect(extracted, '{"decision":"rest","sessionName":"Recovery"}');
    });
  });

  group('PlannerResponseParser', () {
    const parser = PlannerResponseParser();

    test('parses valid planner response', () {
      const raw = '''
{
  "decision": "train",
  "sessionName": "Lower Body Strength",
  "rationaleGoalAlignment": "Matches hypertrophy goal while managing fatigue.",
  "durationMinutes": 65,
  "intensity": "moderate",
  "readinessInterpretation": "Readiness supports a normal training day.",
  "exercises": [
    {"name":"Back Squat","sets":4,"reps":"5","rpe":7.5,"restSeconds":150,"notes":"Controlled tempo"},
    {"name":"Romanian Deadlift","sets":3,"reps":"8","rpe":7.0,"restSeconds":120,"notes":"Keep back neutral"}
  ],
  "substitutions": [
    {"exercise":"Back Squat","alternatives":["Leg Press","Goblet Squat"],"reason":"If barbell rack unavailable"}
  ],
  "warnings": ["Stop if knee pain rises above mild discomfort."],
  "reasoning": "Recent workload and sleep data support moderate intensity.",
  "confidence": 0.86
}
''';

      final plan = parser.parse(raw);

      expect(plan.sessionName, 'Lower Body Strength');
      expect(plan.durationMinutes, 65);
      expect(plan.exercises.length, 2);
      expect(plan.confidence, closeTo(0.86, 0.001));
    });

    test('throws validation error when confidence is out of range', () {
      const raw = '''
{
  "decision": "train",
  "sessionName": "Upper Body",
  "rationaleGoalAlignment": "Goal aligned",
  "durationMinutes": 55,
  "intensity": "high",
  "readinessInterpretation": "Good to train.",
  "exercises": [{"name":"Bench Press","sets":3,"reps":"5"}],
  "substitutions": [],
  "warnings": [],
  "reasoning": "Looks good.",
  "confidence": 1.4
}
''';

      expect(
        () => parser.parse(raw),
        throwsA(
          isA<AiPlannerException>().having(
            (item) => item.code,
            'code',
            AiPlannerErrorCode.invalidResponse,
          ),
        ),
      );
    });

    test('throws validation error for missing required field', () {
      const raw = '''
{
  "decision": "train",
  "rationaleGoalAlignment": "Goal aligned",
  "durationMinutes": 55,
  "intensity": "high",
  "readinessInterpretation": "Good to train.",
  "exercises": [{"name":"Bench Press","sets":3,"reps":"5"}],
  "substitutions": [],
  "warnings": [],
  "reasoning": "Looks good.",
  "confidence": 0.9
}
''';

      expect(
        () => parser.parse(raw),
        throwsA(isA<AiPlannerException>()),
      );
    });
  });
}
