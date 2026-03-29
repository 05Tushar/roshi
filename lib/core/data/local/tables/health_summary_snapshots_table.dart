import 'package:drift/drift.dart';

import 'user_profiles_table.dart';

class HealthSummarySnapshots extends Table {
  @override
  String get tableName => 'health_summary_snapshots';

  TextColumn get id => text()();
  TextColumn get userProfileId => text()
      .nullable()
      .references(UserProfiles, #id, onDelete: KeyAction.setNull)();
  TextColumn get source => text().withLength(min: 1, max: 80)();
  IntColumn get capturedAt => integer()();
  RealColumn get restingHr => real().nullable()();
  RealColumn get hrvMs => real().nullable()();
  IntColumn get sleepMinutes => integer().nullable()();
  IntColumn get steps => integer().nullable()();
  RealColumn get activeEnergyKcal => real().nullable()();
  RealColumn get readinessScore => real().nullable()();
  TextColumn get rawPayloadJson => text().nullable()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
