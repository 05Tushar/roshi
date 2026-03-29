import 'package:drift/drift.dart';

import '../../domain/models/injury_restriction_model.dart';
import '../../domain/models/user_goal_preferences_model.dart';
import '../../domain/models/user_profile_model.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../local/app_database.dart';
import '../local/mappers/iterable_extensions.dart';
import '../local/mappers/serialization_mappers.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  UserProfileRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<UserProfileModel?> getUserProfile(String userId) async {
    final row = await (_db.select(_db.userProfiles)
          ..where((tbl) => tbl.id.equals(userId)))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }
    return _mapProfile(row);
  }

  @override
  Future<void> upsertUserProfile(UserProfileModel profile) {
    return _db.into(_db.userProfiles).insertOnConflictUpdate(
          UserProfilesCompanion(
            id: Value(profile.id),
            displayName: Value(profile.displayName),
            age: Value(profile.age),
            heightCm: Value(profile.heightCm),
            weightKg: Value(profile.weightKg),
            biologicalSex: Value(profile.biologicalSex?.name),
            trainingExperience: Value(profile.trainingExperience?.name),
            createdAt: Value(toEpochMs(profile.createdAt)),
            updatedAt: Value(toEpochMs(profile.updatedAt)),
          ),
        );
  }

  @override
  Future<UserGoalPreferencesModel?> getGoalPreferences(String userId) async {
    final row = await (_db.select(_db.userGoalPreferences)
          ..where((tbl) => tbl.userProfileId.equals(userId))
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.updatedAt,
                  mode: OrderingMode.desc,
                ),
          ])
          ..limit(1))
        .getSingleOrNull();
    if (row == null) {
      return null;
    }

    return UserGoalPreferencesModel(
      id: row.id,
      userProfileId: row.userProfileId,
      primaryGoal: row.primaryGoal,
      targetWorkoutsPerWeek: row.targetWorkoutsPerWeek,
      preferredSessionMinutes: row.preferredSessionMinutes,
      preferredSplit: row.preferredSplit,
      aiSetupPrompt: row.aiSetupPrompt,
      equipmentAccess: decodeStringList(row.equipmentAccessJson),
      notes: row.notes,
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }

  @override
  Future<void> upsertGoalPreferences(UserGoalPreferencesModel preferences) {
    return _db.into(_db.userGoalPreferences).insertOnConflictUpdate(
          UserGoalPreferencesCompanion(
            id: Value(preferences.id),
            userProfileId: Value(preferences.userProfileId),
            primaryGoal: Value(preferences.primaryGoal),
            targetWorkoutsPerWeek: Value(preferences.targetWorkoutsPerWeek),
            preferredSessionMinutes: Value(preferences.preferredSessionMinutes),
            preferredSplit: Value(preferences.preferredSplit),
            aiSetupPrompt: Value(preferences.aiSetupPrompt),
            equipmentAccessJson: Value(
              encodeStringList(preferences.equipmentAccess),
            ),
            notes: Value(preferences.notes),
            createdAt: Value(toEpochMs(preferences.createdAt)),
            updatedAt: Value(toEpochMs(preferences.updatedAt)),
          ),
        );
  }

  @override
  Future<List<InjuryRestrictionModel>> getInjuriesAndRestrictions(
    String userId,
  ) async {
    final rows = await (_db.select(_db.injuriesRestrictions)
          ..where((tbl) => tbl.userProfileId.equals(userId))
          ..orderBy([
            (tbl) => OrderingTerm(
                  expression: tbl.updatedAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();

    return rows.map(_mapRestriction).toList(growable: false);
  }

  @override
  Future<void> upsertInjuryOrRestriction(InjuryRestrictionModel restriction) {
    return _db.into(_db.injuriesRestrictions).insertOnConflictUpdate(
          InjuriesRestrictionsCompanion(
            id: Value(restriction.id),
            userProfileId: Value(restriction.userProfileId),
            bodyRegion: Value(restriction.bodyRegion),
            restrictionType: Value(restriction.restrictionType.name),
            severity: Value(restriction.severity.name),
            notes: Value(restriction.notes),
            isActive: Value(restriction.isActive),
            startedAt: Value(restriction.startedAt?.millisecondsSinceEpoch),
            endedAt: Value(restriction.endedAt?.millisecondsSinceEpoch),
            createdAt: Value(toEpochMs(restriction.createdAt)),
            updatedAt: Value(toEpochMs(restriction.updatedAt)),
          ),
        );
  }

  @override
  Future<void> setRestrictionInactive({
    required String restrictionId,
    required DateTime endedAt,
  }) {
    return (_db.update(_db.injuriesRestrictions)
          ..where((tbl) => tbl.id.equals(restrictionId)))
        .write(
      InjuriesRestrictionsCompanion(
        isActive: const Value(false),
        endedAt: Value(toEpochMs(endedAt)),
        updatedAt: Value(toEpochMs(DateTime.now())),
      ),
    );
  }

  UserProfileModel _mapProfile(UserProfile row) {
    return UserProfileModel(
      id: row.id,
      displayName: row.displayName,
      age: row.age,
      heightCm: row.heightCm,
      weightKg: row.weightKg,
      biologicalSex: BiologicalSex.values
          .firstWhereOrNull((v) => v.name == row.biologicalSex),
      trainingExperience: TrainingExperienceLevel.values
          .firstWhereOrNull((v) => v.name == row.trainingExperience),
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }

  InjuryRestrictionModel _mapRestriction(InjuriesRestriction row) {
    return InjuryRestrictionModel(
      id: row.id,
      userProfileId: row.userProfileId,
      bodyRegion: row.bodyRegion,
      restrictionType: RestrictionType.values.firstWhere(
        (v) => v.name == row.restrictionType,
        orElse: () => RestrictionType.injury,
      ),
      severity: RestrictionSeverity.values.firstWhere(
        (v) => v.name == row.severity,
        orElse: () => RestrictionSeverity.medium,
      ),
      notes: row.notes,
      isActive: row.isActive,
      startedAt: row.startedAt == null ? null : fromEpochMs(row.startedAt!),
      endedAt: row.endedAt == null ? null : fromEpochMs(row.endedAt!),
      createdAt: fromEpochMs(row.createdAt),
      updatedAt: fromEpochMs(row.updatedAt),
    );
  }
}
