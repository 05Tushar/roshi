import '../domain/workout_recommendation.dart';

abstract class RecommendationEngine {
  Future<WorkoutRecommendation?> recommendNextWorkout({
    required bool hasApiKey,
  });
}

class LocalFallbackRecommendationEngine implements RecommendationEngine {
  @override
  Future<WorkoutRecommendation?> recommendNextWorkout({
    required bool hasApiKey,
  }) async {
    return const WorkoutRecommendation(
      title: 'Fallback Full Body Session',
      blocks: ['Squat 3x5', 'Bench Press 3x5', 'Row 3x8'],
      rationale: 'Used local fallback because API key is not configured.',
    );
  }
}
