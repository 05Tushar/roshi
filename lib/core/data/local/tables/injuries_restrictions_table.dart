import 'package:drift/drift.dart';

import 'user_profiles_table.dart';

class InjuriesRestrictions extends Table {
  @override
  String get tableName => 'injuries_restrictions';

  TextColumn get id => text()();
  TextColumn get userProfileId =>
      text().references(UserProfiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get bodyRegion => text().withLength(min: 1, max: 120)();
  TextColumn get restrictionType => text()();
  TextColumn get severity => text()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get startedAt => integer().nullable()();
  IntColumn get endedAt => integer().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
