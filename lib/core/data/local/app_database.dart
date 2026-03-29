import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/ai_chat_messages_table.dart';
import 'tables/ai_chat_sessions_table.dart';
import 'tables/api_key_status_metadata_table.dart';
import 'tables/exercise_catalog_entries_table.dart';
import 'tables/health_summary_snapshots_table.dart';
import 'tables/injuries_restrictions_table.dart';
import 'tables/recommendation_history_entries_table.dart';
import 'tables/user_goal_preferences_table.dart';
import 'tables/user_profiles_table.dart';
import 'tables/workout_exercises_table.dart';
import 'tables/workout_sessions_table.dart';
import 'tables/workout_sets_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UserProfiles,
    UserGoalPreferences,
    InjuriesRestrictions,
    ApiKeyStatusMetadata,
    ExerciseCatalogEntries,
    WorkoutSessions,
    WorkoutExercises,
    WorkoutSets,
    RecommendationHistoryEntries,
    AiChatSessions,
    AiChatMessages,
    HealthSummarySnapshots,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 1) {
            await m.createAll();
          }
          if (from < 2) {
            await m.addColumn(
                userGoalPreferences, userGoalPreferences.aiSetupPrompt);
          }
          await _createIndexes();
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          await customStatement('PRAGMA journal_mode = WAL;');
        },
      );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_goal_pref_user_id ON user_goal_preferences(user_profile_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_injuries_user_id ON injuries_restrictions(user_profile_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_workout_sessions_user_id ON workout_sessions(user_profile_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_workout_sessions_started_at ON workout_sessions(started_at);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_workout_exercises_session_id ON workout_exercises(workout_session_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_workout_sets_exercise_id ON workout_sets(workout_exercise_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_recommendation_created_at ON recommendation_history_entries(created_at);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_ai_chat_messages_session_created ON ai_chat_messages(session_id, created_at);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_health_snapshots_user_captured ON health_summary_snapshots(user_profile_id, captured_at);',
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final appDocumentsDir = await getApplicationDocumentsDirectory();
    final file = File(p.join(appDocumentsDir.path, 'roshi.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
