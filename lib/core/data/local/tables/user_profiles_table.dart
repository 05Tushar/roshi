import 'package:drift/drift.dart';

class UserProfiles extends Table {
  @override
  String get tableName => 'user_profiles';

  TextColumn get id => text()();
  TextColumn get displayName => text().withLength(min: 1, max: 120)();
  IntColumn get age => integer().nullable()();
  RealColumn get heightCm => real().nullable()();
  RealColumn get weightKg => real().nullable()();
  TextColumn get biologicalSex => text().nullable()();
  TextColumn get trainingExperience => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
