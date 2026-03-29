import 'package:drift/drift.dart';

class ApiKeyStatusMetadata extends Table {
  @override
  String get tableName => 'api_key_status_metadata';

  TextColumn get id => text()();
  TextColumn get provider => text()();
  BoolColumn get isConfigured => boolean().withDefault(const Constant(false))();
  IntColumn get lastValidatedAt => integer().nullable()();
  IntColumn get lastErrorAt => integer().nullable()();
  TextColumn get lastErrorMessage => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {provider},
      ];
}
