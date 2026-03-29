import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/coach_chat/presentation/screens/ai_coach_chat_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/history/presentation/screens/exercise_history_screen.dart';
import '../../features/history/presentation/screens/workout_session_detail_screen.dart';
import '../../features/home/presentation/screens/today_home_screen.dart';
import '../../features/integrations/presentation/screens/integrations_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/progress/presentation/screens/progress_screen.dart';
import '../../features/recommendations/presentation/screens/recommendation_details_screen.dart';
import '../../features/settings/presentation/screens/ai_key_settings_screen.dart';
import '../../features/settings/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/workout_logger/presentation/screens/workout_logger_screen.dart';
import '../config/app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splashPath,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPath,
        builder: (context, state) => OnboardingScreen(
          isEditMode: state.uri.queryParameters['mode'] == 'edit',
        ),
      ),
      GoRoute(
        path: AppRoutes.homePath,
        builder: (context, state) => const TodayHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.workoutLoggerPath,
        builder: (context, state) => const WorkoutLoggerScreen(),
      ),
      GoRoute(
        path: AppRoutes.recommendationDetailsPath,
        builder: (context, state) => const RecommendationDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.aiCoachChatPath,
        builder: (context, state) => const AiCoachChatScreen(),
      ),
      GoRoute(
        path: AppRoutes.historyPath,
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.workoutSessionDetailPathTemplate,
        builder: (context, state) {
          final sessionId = state.pathParameters['sessionId'] ?? '';
          return WorkoutSessionDetailScreen(sessionId: sessionId);
        },
      ),
      GoRoute(
        path: AppRoutes.exerciseHistoryPathTemplate,
        builder: (context, state) {
          final exerciseId = state.pathParameters['exerciseId'] ?? '';
          return ExerciseHistoryScreen(exerciseId: exerciseId);
        },
      ),
      GoRoute(
        path: AppRoutes.progressPath,
        builder: (context, state) => const ProgressScreen(),
      ),
      GoRoute(
        path: AppRoutes.integrationsPath,
        builder: (context, state) => const IntegrationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsPath,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.profilePath,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.aiKeySettingsPath,
        builder: (context, state) => const AiKeySettingsScreen(),
      ),
    ],
  );
});
