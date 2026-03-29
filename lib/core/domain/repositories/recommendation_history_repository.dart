import '../models/recommendation_history_model.dart';

abstract class RecommendationHistoryRepository {
  Future<void> addRecommendation(RecommendationHistoryModel recommendation);
  Future<List<RecommendationHistoryModel>> getRecentRecommendations({
    int limit = 50,
  });
  Future<void> setRecommendationFeedback({
    required String recommendationId,
    required bool accepted,
    String? feedback,
  });
}
