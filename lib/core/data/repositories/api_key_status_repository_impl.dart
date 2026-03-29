import 'package:drift/drift.dart';

import '../../domain/models/api_key_status_metadata_model.dart';
import '../../domain/repositories/api_key_status_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/iterable_extensions.dart';
import '../local/mappers/serialization_mappers.dart';

class ApiKeyStatusRepositoryImpl implements ApiKeyStatusRepository {
  ApiKeyStatusRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<ApiKeyStatusMetadataModel?> getStatus(AiProviderType provider) async {
    final row = await (_db.select(_db.apiKeyStatusMetadata)
          ..where((tbl) => tbl.provider.equals(provider.name)))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }
    return _map(row);
  }

  @override
  Future<void> upsertStatus(ApiKeyStatusMetadataModel status) {
    return _db.into(_db.apiKeyStatusMetadata).insertOnConflictUpdate(
          ApiKeyStatusMetadataCompanion(
            id: Value(status.id),
            provider: Value(status.provider.name),
            isConfigured: Value(status.isConfigured),
            lastValidatedAt:
                Value(status.lastValidatedAt?.millisecondsSinceEpoch),
            lastErrorAt: Value(status.lastErrorAt?.millisecondsSinceEpoch),
            lastErrorMessage: Value(status.lastErrorMessage),
            createdAt: Value(toEpochMs(status.createdAt)),
            updatedAt: Value(toEpochMs(status.updatedAt)),
          ),
        );
  }

  @override
  Future<void> setConfigured({
    required AiProviderType provider,
    required bool isConfigured,
  }) {
    return _upsertByProvider(
      provider,
      ApiKeyStatusMetadataCompanion(
        isConfigured: Value(isConfigured),
        updatedAt: Value(toEpochMs(DateTime.now())),
        lastErrorAt: isConfigured ? const Value.absent() : const Value(null),
        lastErrorMessage: isConfigured
            ? const Value.absent()
            : const Value('API key is not configured'),
      ),
    );
  }

  @override
  Future<void> markValidationSuccess(AiProviderType provider) {
    final now = DateTime.now();
    return _upsertByProvider(
      provider,
      ApiKeyStatusMetadataCompanion(
        isConfigured: const Value(true),
        lastValidatedAt: Value(toEpochMs(now)),
        lastErrorAt: const Value(null),
        lastErrorMessage: const Value(null),
        updatedAt: Value(toEpochMs(now)),
      ),
    );
  }

  @override
  Future<void> markValidationFailure({
    required AiProviderType provider,
    required String message,
  }) {
    final now = DateTime.now();
    return _upsertByProvider(
      provider,
      ApiKeyStatusMetadataCompanion(
        isConfigured: const Value(false),
        lastErrorAt: Value(toEpochMs(now)),
        lastErrorMessage: Value(message),
        updatedAt: Value(toEpochMs(now)),
      ),
    );
  }

  Future<void> _upsertByProvider(
    AiProviderType provider,
    ApiKeyStatusMetadataCompanion companion,
  ) async {
    final existing = await getStatus(provider);
    if (existing == null) {
      final now = DateTime.now();
      await upsertStatus(
        ApiKeyStatusMetadataModel(
          id: 'api-key-${provider.name}',
          provider: provider,
          isConfigured: companion.isConfigured.present
              ? companion.isConfigured.value
              : false,
          createdAt: now,
          updatedAt: companion.updatedAt.present
              ? fromEpochMs(companion.updatedAt.value)
              : now,
          lastValidatedAt: companion.lastValidatedAt.present
              ? companion.lastValidatedAt.value == null
                  ? null
                  : fromEpochMs(companion.lastValidatedAt.value!)
              : null,
          lastErrorAt: companion.lastErrorAt.present
              ? companion.lastErrorAt.value == null
                  ? null
                  : fromEpochMs(companion.lastErrorAt.value!)
              : null,
          lastErrorMessage: companion.lastErrorMessage.present
              ? companion.lastErrorMessage.value
              : null,
        ),
      );
      return;
    }

    await (_db.update(_db.apiKeyStatusMetadata)
          ..where((tbl) => tbl.provider.equals(provider.name)))
        .write(companion);
  }

  ApiKeyStatusMetadataModel _map(ApiKeyStatusMetadataData row) {
    return ApiKeyStatusMetadataModel(
      id: row.id,
      provider: AiProviderType.values
              .firstWhereOrNull((item) => item.name == row.provider) ??
          AiProviderType.gemini,
      isConfigured: row.isConfigured,
      lastValidatedAt: row.lastValidatedAt == null
          ? null
          : fromEpochMs(row.lastValidatedAt!),
      lastErrorAt:
          row.lastErrorAt == null ? null : fromEpochMs(row.lastErrorAt!),
      lastErrorMessage: row.lastErrorMessage,
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }
}
