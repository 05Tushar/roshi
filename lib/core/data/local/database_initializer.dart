import '../repositories/api_key_status_repository_impl.dart';
import '../../domain/models/api_key_status_metadata_model.dart';
import 'app_database.dart';
import 'seed/exercise_catalog_seeder.dart';

class LocalDatabaseInitializer {
  LocalDatabaseInitializer(this._database);

  final AppDatabase _database;

  Future<void> initialize() async {
    await _database.customSelect('SELECT 1;').getSingle();

    final seeder = ExerciseCatalogSeeder(_database);
    await seeder.seedStarterCatalog();

    final apiKeyRepository = ApiKeyStatusRepositoryImpl(_database);
    final existing = await apiKeyRepository.getStatus(AiProviderType.gemini);
    if (existing == null) {
      final now = DateTime.now();
      await apiKeyRepository.upsertStatus(
        ApiKeyStatusMetadataModel(
          id: 'api-key-status-gemini',
          provider: AiProviderType.gemini,
          isConfigured: false,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
  }
}
