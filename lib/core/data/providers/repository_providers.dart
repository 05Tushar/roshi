import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/ai_chat_repository.dart';
import '../../domain/repositories/api_key_status_repository.dart';
import '../../domain/repositories/exercise_catalog_repository.dart';
import '../../domain/repositories/health_summary_repository.dart';
import '../../domain/repositories/recommendation_history_repository.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../../domain/repositories/workout_repository.dart';
import '../repositories/ai_chat_repository_impl.dart';
import '../repositories/api_key_status_repository_impl.dart';
import '../repositories/exercise_catalog_repository_impl.dart';
import '../repositories/health_summary_repository_impl.dart';
import '../repositories/recommendation_history_repository_impl.dart';
import '../repositories/user_profile_repository_impl.dart';
import '../repositories/workout_repository_impl.dart';
import 'app_database_provider.dart';

final userProfileRepositoryProvider = Provider<UserProfileRepository>((ref) {
  return UserProfileRepositoryImpl(ref.watch(appDatabaseProvider));
});

final apiKeyStatusRepositoryProvider = Provider<ApiKeyStatusRepository>((ref) {
  return ApiKeyStatusRepositoryImpl(ref.watch(appDatabaseProvider));
});

final exerciseCatalogRepositoryProvider =
    Provider<ExerciseCatalogRepository>((ref) {
  return ExerciseCatalogRepositoryImpl(ref.watch(appDatabaseProvider));
});

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepositoryImpl(ref.watch(appDatabaseProvider));
});

final recommendationHistoryRepositoryProvider =
    Provider<RecommendationHistoryRepository>((ref) {
  return RecommendationHistoryRepositoryImpl(ref.watch(appDatabaseProvider));
});

final aiChatRepositoryProvider = Provider<AiChatRepository>((ref) {
  return AiChatRepositoryImpl(ref.watch(appDatabaseProvider));
});

final healthSummaryRepositoryProvider =
    Provider<HealthSummaryRepository>((ref) {
  return HealthSummaryRepositoryImpl(ref.watch(appDatabaseProvider));
});
