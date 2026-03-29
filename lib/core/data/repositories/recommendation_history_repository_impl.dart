import 'package:drift/drift.dart';

import '../../domain/models/recommendation_history_model.dart';
import '../../domain/repositories/recommendation_history_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/serialization_mappers.dart';

class RecommendationHistoryRepositoryImpl
    implements RecommendationHistoryRepository {
  RecommendationHistoryRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<void> addRecommendation(RecommendationHistoryModel recommendation) {
    return _db.into(_db.recommendationHistoryEntries).insertOnConflictUpdate(
          RecommendationHistoryEntriesCompanion(
            id: Value(recommendation.id),
            userProfileId: Value(recommendation.userProfileId),
            workoutSessionId: Value(recommendation.workoutSessionId),
            modelName: Value(recommendation.modelName),
            promptVersion: Value(recommendation.promptVersion),
            inputSummary: Value(recommendation.inputSummary),
            recommendationJson: Value(recommendation.recommendationJson),
            rationale: Value(recommendation.rationale),
            accepted: Value(recommendation.accepted),
            feedback: Value(recommendation.feedback),
            createdAt: Value(toEpochMs(recommendation.createdAt)),
            updatedAt: Value(toEpochMs(recommendation.updatedAt)),
          ),
        );
  }

  @override
  Future<List<RecommendationHistoryModel>> getRecentRecommendations({
    int limit = 50,
  }) async {
    final rows = await (_db.select(_db.recommendationHistoryEntries)
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.createdAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(limit))
        .get();

    return rows
        .map(
          (row) => RecommendationHistoryModel(
            id: row.id,
            userProfileId: row.userProfileId,
            workoutSessionId: row.workoutSessionId,
            modelName: row.modelName,
            promptVersion: row.promptVersion,
            inputSummary: row.inputSummary,
            recommendationJson: row.recommendationJson,
            rationale: row.rationale,
            accepted: row.accepted,
            feedback: row.feedback,
            createdAt: fromEpochMs(row.createdAt),
            updatedAt: fromEpochMs(row.updatedAt),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<void> setRecommendationFeedback({
    required String recommendationId,
    required bool accepted,
    String? feedback,
  }) {
    return (_db.update(_db.recommendationHistoryEntries)
          ..where((tbl) => tbl.id.equals(recommendationId)))
        .write(
      RecommendationHistoryEntriesCompanion(
        accepted: Value(accepted),
        feedback: Value(feedback),
        updatedAt: Value(toEpochMs(DateTime.now())),
      ),
    );
  }
}
