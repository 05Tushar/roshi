import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_constants.dart';
import '../../providers/ai_key_providers.dart';
import '../data/gemini_ai_planner_service.dart';
import '../domain/models/planner_request.dart';
import '../domain/services/ai_planner_service.dart';

final plannerServiceConfigProvider = Provider<PlannerServiceConfig>((ref) {
  return const PlannerServiceConfig(
    modelName: AppConstants.defaultGeminiPlannerModel,
    timeout: Duration(seconds: 18),
    maxRetries: 2,
    debugLogging: kDebugMode,
  );
});

final aiPlannerServiceProvider = Provider<AiPlannerService>((ref) {
  return GeminiAiPlannerService(
    keyStorageService: ref.watch(aiKeyStorageServiceProvider),
    defaultConfig: ref.watch(plannerServiceConfigProvider),
  );
});
