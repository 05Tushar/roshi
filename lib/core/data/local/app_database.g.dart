// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _heightCmMeta =
      const VerificationMeta('heightCm');
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
      'height_cm', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _weightKgMeta =
      const VerificationMeta('weightKg');
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
      'weight_kg', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _biologicalSexMeta =
      const VerificationMeta('biologicalSex');
  @override
  late final GeneratedColumn<String> biologicalSex = GeneratedColumn<String>(
      'biological_sex', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _trainingExperienceMeta =
      const VerificationMeta('trainingExperience');
  @override
  late final GeneratedColumn<String> trainingExperience =
      GeneratedColumn<String>('training_experience', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        displayName,
        age,
        heightCm,
        weightKg,
        biologicalSex,
        trainingExperience,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<UserProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    }
    if (data.containsKey('height_cm')) {
      context.handle(_heightCmMeta,
          heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta));
    }
    if (data.containsKey('weight_kg')) {
      context.handle(_weightKgMeta,
          weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta));
    }
    if (data.containsKey('biological_sex')) {
      context.handle(
          _biologicalSexMeta,
          biologicalSex.isAcceptableOrUnknown(
              data['biological_sex']!, _biologicalSexMeta));
    }
    if (data.containsKey('training_experience')) {
      context.handle(
          _trainingExperienceMeta,
          trainingExperience.isAcceptableOrUnknown(
              data['training_experience']!, _trainingExperienceMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age']),
      heightCm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}height_cm']),
      weightKg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_kg']),
      biologicalSex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}biological_sex']),
      trainingExperience: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}training_experience']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final String id;
  final String displayName;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final String? biologicalSex;
  final String? trainingExperience;
  final int createdAt;
  final int updatedAt;
  const UserProfile(
      {required this.id,
      required this.displayName,
      this.age,
      this.heightCm,
      this.weightKg,
      this.biologicalSex,
      this.trainingExperience,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || biologicalSex != null) {
      map['biological_sex'] = Variable<String>(biologicalSex);
    }
    if (!nullToAbsent || trainingExperience != null) {
      map['training_experience'] = Variable<String>(trainingExperience);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      biologicalSex: biologicalSex == null && nullToAbsent
          ? const Value.absent()
          : Value(biologicalSex),
      trainingExperience: trainingExperience == null && nullToAbsent
          ? const Value.absent()
          : Value(trainingExperience),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      age: serializer.fromJson<int?>(json['age']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      biologicalSex: serializer.fromJson<String?>(json['biologicalSex']),
      trainingExperience:
          serializer.fromJson<String?>(json['trainingExperience']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'age': serializer.toJson<int?>(age),
      'heightCm': serializer.toJson<double?>(heightCm),
      'weightKg': serializer.toJson<double?>(weightKg),
      'biologicalSex': serializer.toJson<String?>(biologicalSex),
      'trainingExperience': serializer.toJson<String?>(trainingExperience),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserProfile copyWith(
          {String? id,
          String? displayName,
          Value<int?> age = const Value.absent(),
          Value<double?> heightCm = const Value.absent(),
          Value<double?> weightKg = const Value.absent(),
          Value<String?> biologicalSex = const Value.absent(),
          Value<String?> trainingExperience = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      UserProfile(
        id: id ?? this.id,
        displayName: displayName ?? this.displayName,
        age: age.present ? age.value : this.age,
        heightCm: heightCm.present ? heightCm.value : this.heightCm,
        weightKg: weightKg.present ? weightKg.value : this.weightKg,
        biologicalSex:
            biologicalSex.present ? biologicalSex.value : this.biologicalSex,
        trainingExperience: trainingExperience.present
            ? trainingExperience.value
            : this.trainingExperience,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      age: data.age.present ? data.age.value : this.age,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      trainingExperience: data.trainingExperience.present
          ? data.trainingExperience.value
          : this.trainingExperience,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('trainingExperience: $trainingExperience, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, displayName, age, heightCm, weightKg,
      biologicalSex, trainingExperience, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.age == this.age &&
          other.heightCm == this.heightCm &&
          other.weightKg == this.weightKg &&
          other.biologicalSex == this.biologicalSex &&
          other.trainingExperience == this.trainingExperience &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<int?> age;
  final Value<double?> heightCm;
  final Value<double?> weightKg;
  final Value<String?> biologicalSex;
  final Value<String?> trainingExperience;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.trainingExperience = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required String id,
    required String displayName,
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.trainingExperience = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        displayName = Value(displayName),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<UserProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<int>? age,
    Expression<double>? heightCm,
    Expression<double>? weightKg,
    Expression<String>? biologicalSex,
    Expression<String>? trainingExperience,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (age != null) 'age': age,
      if (heightCm != null) 'height_cm': heightCm,
      if (weightKg != null) 'weight_kg': weightKg,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (trainingExperience != null) 'training_experience': trainingExperience,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? displayName,
      Value<int?>? age,
      Value<double?>? heightCm,
      Value<double?>? weightKg,
      Value<String?>? biologicalSex,
      Value<String?>? trainingExperience,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      trainingExperience: trainingExperience ?? this.trainingExperience,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (trainingExperience.present) {
      map['training_experience'] = Variable<String>(trainingExperience.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('trainingExperience: $trainingExperience, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserGoalPreferencesTable extends UserGoalPreferences
    with TableInfo<$UserGoalPreferencesTable, UserGoalPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserGoalPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE CASCADE'));
  static const VerificationMeta _primaryGoalMeta =
      const VerificationMeta('primaryGoal');
  @override
  late final GeneratedColumn<String> primaryGoal = GeneratedColumn<String>(
      'primary_goal', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _targetWorkoutsPerWeekMeta =
      const VerificationMeta('targetWorkoutsPerWeek');
  @override
  late final GeneratedColumn<int> targetWorkoutsPerWeek = GeneratedColumn<int>(
      'target_workouts_per_week', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _preferredSessionMinutesMeta =
      const VerificationMeta('preferredSessionMinutes');
  @override
  late final GeneratedColumn<int> preferredSessionMinutes =
      GeneratedColumn<int>('preferred_session_minutes', aliasedName, false,
          type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _preferredSplitMeta =
      const VerificationMeta('preferredSplit');
  @override
  late final GeneratedColumn<String> preferredSplit = GeneratedColumn<String>(
      'preferred_split', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _aiSetupPromptMeta =
      const VerificationMeta('aiSetupPrompt');
  @override
  late final GeneratedColumn<String> aiSetupPrompt = GeneratedColumn<String>(
      'ai_setup_prompt', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _equipmentAccessJsonMeta =
      const VerificationMeta('equipmentAccessJson');
  @override
  late final GeneratedColumn<String> equipmentAccessJson =
      GeneratedColumn<String>('equipment_access_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        primaryGoal,
        targetWorkoutsPerWeek,
        preferredSessionMinutes,
        preferredSplit,
        aiSetupPrompt,
        equipmentAccessJson,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_goal_preferences';
  @override
  VerificationContext validateIntegrity(Insertable<UserGoalPreference> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    } else if (isInserting) {
      context.missing(_userProfileIdMeta);
    }
    if (data.containsKey('primary_goal')) {
      context.handle(
          _primaryGoalMeta,
          primaryGoal.isAcceptableOrUnknown(
              data['primary_goal']!, _primaryGoalMeta));
    } else if (isInserting) {
      context.missing(_primaryGoalMeta);
    }
    if (data.containsKey('target_workouts_per_week')) {
      context.handle(
          _targetWorkoutsPerWeekMeta,
          targetWorkoutsPerWeek.isAcceptableOrUnknown(
              data['target_workouts_per_week']!, _targetWorkoutsPerWeekMeta));
    } else if (isInserting) {
      context.missing(_targetWorkoutsPerWeekMeta);
    }
    if (data.containsKey('preferred_session_minutes')) {
      context.handle(
          _preferredSessionMinutesMeta,
          preferredSessionMinutes.isAcceptableOrUnknown(
              data['preferred_session_minutes']!,
              _preferredSessionMinutesMeta));
    } else if (isInserting) {
      context.missing(_preferredSessionMinutesMeta);
    }
    if (data.containsKey('preferred_split')) {
      context.handle(
          _preferredSplitMeta,
          preferredSplit.isAcceptableOrUnknown(
              data['preferred_split']!, _preferredSplitMeta));
    }
    if (data.containsKey('ai_setup_prompt')) {
      context.handle(
          _aiSetupPromptMeta,
          aiSetupPrompt.isAcceptableOrUnknown(
              data['ai_setup_prompt']!, _aiSetupPromptMeta));
    }
    if (data.containsKey('equipment_access_json')) {
      context.handle(
          _equipmentAccessJsonMeta,
          equipmentAccessJson.isAcceptableOrUnknown(
              data['equipment_access_json']!, _equipmentAccessJsonMeta));
    } else if (isInserting) {
      context.missing(_equipmentAccessJsonMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserGoalPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserGoalPreference(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}user_profile_id'])!,
      primaryGoal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}primary_goal'])!,
      targetWorkoutsPerWeek: attachedDatabase.typeMapping.read(DriftSqlType.int,
          data['${effectivePrefix}target_workouts_per_week'])!,
      preferredSessionMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}preferred_session_minutes'])!,
      preferredSplit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}preferred_split']),
      aiSetupPrompt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ai_setup_prompt']),
      equipmentAccessJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}equipment_access_json'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $UserGoalPreferencesTable createAlias(String alias) {
    return $UserGoalPreferencesTable(attachedDatabase, alias);
  }
}

class UserGoalPreference extends DataClass
    implements Insertable<UserGoalPreference> {
  final String id;
  final String userProfileId;
  final String primaryGoal;
  final int targetWorkoutsPerWeek;
  final int preferredSessionMinutes;
  final String? preferredSplit;
  final String? aiSetupPrompt;
  final String equipmentAccessJson;
  final String? notes;
  final int createdAt;
  final int updatedAt;
  const UserGoalPreference(
      {required this.id,
      required this.userProfileId,
      required this.primaryGoal,
      required this.targetWorkoutsPerWeek,
      required this.preferredSessionMinutes,
      this.preferredSplit,
      this.aiSetupPrompt,
      required this.equipmentAccessJson,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_profile_id'] = Variable<String>(userProfileId);
    map['primary_goal'] = Variable<String>(primaryGoal);
    map['target_workouts_per_week'] = Variable<int>(targetWorkoutsPerWeek);
    map['preferred_session_minutes'] = Variable<int>(preferredSessionMinutes);
    if (!nullToAbsent || preferredSplit != null) {
      map['preferred_split'] = Variable<String>(preferredSplit);
    }
    if (!nullToAbsent || aiSetupPrompt != null) {
      map['ai_setup_prompt'] = Variable<String>(aiSetupPrompt);
    }
    map['equipment_access_json'] = Variable<String>(equipmentAccessJson);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserGoalPreferencesCompanion toCompanion(bool nullToAbsent) {
    return UserGoalPreferencesCompanion(
      id: Value(id),
      userProfileId: Value(userProfileId),
      primaryGoal: Value(primaryGoal),
      targetWorkoutsPerWeek: Value(targetWorkoutsPerWeek),
      preferredSessionMinutes: Value(preferredSessionMinutes),
      preferredSplit: preferredSplit == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredSplit),
      aiSetupPrompt: aiSetupPrompt == null && nullToAbsent
          ? const Value.absent()
          : Value(aiSetupPrompt),
      equipmentAccessJson: Value(equipmentAccessJson),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserGoalPreference.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserGoalPreference(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String>(json['userProfileId']),
      primaryGoal: serializer.fromJson<String>(json['primaryGoal']),
      targetWorkoutsPerWeek:
          serializer.fromJson<int>(json['targetWorkoutsPerWeek']),
      preferredSessionMinutes:
          serializer.fromJson<int>(json['preferredSessionMinutes']),
      preferredSplit: serializer.fromJson<String?>(json['preferredSplit']),
      aiSetupPrompt: serializer.fromJson<String?>(json['aiSetupPrompt']),
      equipmentAccessJson:
          serializer.fromJson<String>(json['equipmentAccessJson']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String>(userProfileId),
      'primaryGoal': serializer.toJson<String>(primaryGoal),
      'targetWorkoutsPerWeek': serializer.toJson<int>(targetWorkoutsPerWeek),
      'preferredSessionMinutes':
          serializer.toJson<int>(preferredSessionMinutes),
      'preferredSplit': serializer.toJson<String?>(preferredSplit),
      'aiSetupPrompt': serializer.toJson<String?>(aiSetupPrompt),
      'equipmentAccessJson': serializer.toJson<String>(equipmentAccessJson),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserGoalPreference copyWith(
          {String? id,
          String? userProfileId,
          String? primaryGoal,
          int? targetWorkoutsPerWeek,
          int? preferredSessionMinutes,
          Value<String?> preferredSplit = const Value.absent(),
          Value<String?> aiSetupPrompt = const Value.absent(),
          String? equipmentAccessJson,
          Value<String?> notes = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      UserGoalPreference(
        id: id ?? this.id,
        userProfileId: userProfileId ?? this.userProfileId,
        primaryGoal: primaryGoal ?? this.primaryGoal,
        targetWorkoutsPerWeek:
            targetWorkoutsPerWeek ?? this.targetWorkoutsPerWeek,
        preferredSessionMinutes:
            preferredSessionMinutes ?? this.preferredSessionMinutes,
        preferredSplit:
            preferredSplit.present ? preferredSplit.value : this.preferredSplit,
        aiSetupPrompt:
            aiSetupPrompt.present ? aiSetupPrompt.value : this.aiSetupPrompt,
        equipmentAccessJson: equipmentAccessJson ?? this.equipmentAccessJson,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  UserGoalPreference copyWithCompanion(UserGoalPreferencesCompanion data) {
    return UserGoalPreference(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      primaryGoal:
          data.primaryGoal.present ? data.primaryGoal.value : this.primaryGoal,
      targetWorkoutsPerWeek: data.targetWorkoutsPerWeek.present
          ? data.targetWorkoutsPerWeek.value
          : this.targetWorkoutsPerWeek,
      preferredSessionMinutes: data.preferredSessionMinutes.present
          ? data.preferredSessionMinutes.value
          : this.preferredSessionMinutes,
      preferredSplit: data.preferredSplit.present
          ? data.preferredSplit.value
          : this.preferredSplit,
      aiSetupPrompt: data.aiSetupPrompt.present
          ? data.aiSetupPrompt.value
          : this.aiSetupPrompt,
      equipmentAccessJson: data.equipmentAccessJson.present
          ? data.equipmentAccessJson.value
          : this.equipmentAccessJson,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserGoalPreference(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('primaryGoal: $primaryGoal, ')
          ..write('targetWorkoutsPerWeek: $targetWorkoutsPerWeek, ')
          ..write('preferredSessionMinutes: $preferredSessionMinutes, ')
          ..write('preferredSplit: $preferredSplit, ')
          ..write('aiSetupPrompt: $aiSetupPrompt, ')
          ..write('equipmentAccessJson: $equipmentAccessJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userProfileId,
      primaryGoal,
      targetWorkoutsPerWeek,
      preferredSessionMinutes,
      preferredSplit,
      aiSetupPrompt,
      equipmentAccessJson,
      notes,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserGoalPreference &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.primaryGoal == this.primaryGoal &&
          other.targetWorkoutsPerWeek == this.targetWorkoutsPerWeek &&
          other.preferredSessionMinutes == this.preferredSessionMinutes &&
          other.preferredSplit == this.preferredSplit &&
          other.aiSetupPrompt == this.aiSetupPrompt &&
          other.equipmentAccessJson == this.equipmentAccessJson &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserGoalPreferencesCompanion extends UpdateCompanion<UserGoalPreference> {
  final Value<String> id;
  final Value<String> userProfileId;
  final Value<String> primaryGoal;
  final Value<int> targetWorkoutsPerWeek;
  final Value<int> preferredSessionMinutes;
  final Value<String?> preferredSplit;
  final Value<String?> aiSetupPrompt;
  final Value<String> equipmentAccessJson;
  final Value<String?> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const UserGoalPreferencesCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.primaryGoal = const Value.absent(),
    this.targetWorkoutsPerWeek = const Value.absent(),
    this.preferredSessionMinutes = const Value.absent(),
    this.preferredSplit = const Value.absent(),
    this.aiSetupPrompt = const Value.absent(),
    this.equipmentAccessJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserGoalPreferencesCompanion.insert({
    required String id,
    required String userProfileId,
    required String primaryGoal,
    required int targetWorkoutsPerWeek,
    required int preferredSessionMinutes,
    this.preferredSplit = const Value.absent(),
    this.aiSetupPrompt = const Value.absent(),
    required String equipmentAccessJson,
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userProfileId = Value(userProfileId),
        primaryGoal = Value(primaryGoal),
        targetWorkoutsPerWeek = Value(targetWorkoutsPerWeek),
        preferredSessionMinutes = Value(preferredSessionMinutes),
        equipmentAccessJson = Value(equipmentAccessJson),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<UserGoalPreference> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<String>? primaryGoal,
    Expression<int>? targetWorkoutsPerWeek,
    Expression<int>? preferredSessionMinutes,
    Expression<String>? preferredSplit,
    Expression<String>? aiSetupPrompt,
    Expression<String>? equipmentAccessJson,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (primaryGoal != null) 'primary_goal': primaryGoal,
      if (targetWorkoutsPerWeek != null)
        'target_workouts_per_week': targetWorkoutsPerWeek,
      if (preferredSessionMinutes != null)
        'preferred_session_minutes': preferredSessionMinutes,
      if (preferredSplit != null) 'preferred_split': preferredSplit,
      if (aiSetupPrompt != null) 'ai_setup_prompt': aiSetupPrompt,
      if (equipmentAccessJson != null)
        'equipment_access_json': equipmentAccessJson,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserGoalPreferencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? userProfileId,
      Value<String>? primaryGoal,
      Value<int>? targetWorkoutsPerWeek,
      Value<int>? preferredSessionMinutes,
      Value<String?>? preferredSplit,
      Value<String?>? aiSetupPrompt,
      Value<String>? equipmentAccessJson,
      Value<String?>? notes,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return UserGoalPreferencesCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      targetWorkoutsPerWeek:
          targetWorkoutsPerWeek ?? this.targetWorkoutsPerWeek,
      preferredSessionMinutes:
          preferredSessionMinutes ?? this.preferredSessionMinutes,
      preferredSplit: preferredSplit ?? this.preferredSplit,
      aiSetupPrompt: aiSetupPrompt ?? this.aiSetupPrompt,
      equipmentAccessJson: equipmentAccessJson ?? this.equipmentAccessJson,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (primaryGoal.present) {
      map['primary_goal'] = Variable<String>(primaryGoal.value);
    }
    if (targetWorkoutsPerWeek.present) {
      map['target_workouts_per_week'] =
          Variable<int>(targetWorkoutsPerWeek.value);
    }
    if (preferredSessionMinutes.present) {
      map['preferred_session_minutes'] =
          Variable<int>(preferredSessionMinutes.value);
    }
    if (preferredSplit.present) {
      map['preferred_split'] = Variable<String>(preferredSplit.value);
    }
    if (aiSetupPrompt.present) {
      map['ai_setup_prompt'] = Variable<String>(aiSetupPrompt.value);
    }
    if (equipmentAccessJson.present) {
      map['equipment_access_json'] =
          Variable<String>(equipmentAccessJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserGoalPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('primaryGoal: $primaryGoal, ')
          ..write('targetWorkoutsPerWeek: $targetWorkoutsPerWeek, ')
          ..write('preferredSessionMinutes: $preferredSessionMinutes, ')
          ..write('preferredSplit: $preferredSplit, ')
          ..write('aiSetupPrompt: $aiSetupPrompt, ')
          ..write('equipmentAccessJson: $equipmentAccessJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InjuriesRestrictionsTable extends InjuriesRestrictions
    with TableInfo<$InjuriesRestrictionsTable, InjuriesRestriction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InjuriesRestrictionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE CASCADE'));
  static const VerificationMeta _bodyRegionMeta =
      const VerificationMeta('bodyRegion');
  @override
  late final GeneratedColumn<String> bodyRegion = GeneratedColumn<String>(
      'body_region', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _restrictionTypeMeta =
      const VerificationMeta('restrictionType');
  @override
  late final GeneratedColumn<String> restrictionType = GeneratedColumn<String>(
      'restriction_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _severityMeta =
      const VerificationMeta('severity');
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
      'severity', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
      'started_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<int> endedAt = GeneratedColumn<int>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        bodyRegion,
        restrictionType,
        severity,
        notes,
        isActive,
        startedAt,
        endedAt,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'injuries_restrictions';
  @override
  VerificationContext validateIntegrity(
      Insertable<InjuriesRestriction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    } else if (isInserting) {
      context.missing(_userProfileIdMeta);
    }
    if (data.containsKey('body_region')) {
      context.handle(
          _bodyRegionMeta,
          bodyRegion.isAcceptableOrUnknown(
              data['body_region']!, _bodyRegionMeta));
    } else if (isInserting) {
      context.missing(_bodyRegionMeta);
    }
    if (data.containsKey('restriction_type')) {
      context.handle(
          _restrictionTypeMeta,
          restrictionType.isAcceptableOrUnknown(
              data['restriction_type']!, _restrictionTypeMeta));
    } else if (isInserting) {
      context.missing(_restrictionTypeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(_severityMeta,
          severity.isAcceptableOrUnknown(data['severity']!, _severityMeta));
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InjuriesRestriction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InjuriesRestriction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}user_profile_id'])!,
      bodyRegion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_region'])!,
      restrictionType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}restriction_type'])!,
      severity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}severity'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at']),
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ended_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $InjuriesRestrictionsTable createAlias(String alias) {
    return $InjuriesRestrictionsTable(attachedDatabase, alias);
  }
}

class InjuriesRestriction extends DataClass
    implements Insertable<InjuriesRestriction> {
  final String id;
  final String userProfileId;
  final String bodyRegion;
  final String restrictionType;
  final String severity;
  final String? notes;
  final bool isActive;
  final int? startedAt;
  final int? endedAt;
  final int createdAt;
  final int updatedAt;
  const InjuriesRestriction(
      {required this.id,
      required this.userProfileId,
      required this.bodyRegion,
      required this.restrictionType,
      required this.severity,
      this.notes,
      required this.isActive,
      this.startedAt,
      this.endedAt,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_profile_id'] = Variable<String>(userProfileId);
    map['body_region'] = Variable<String>(bodyRegion);
    map['restriction_type'] = Variable<String>(restrictionType);
    map['severity'] = Variable<String>(severity);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<int>(startedAt);
    }
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(endedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  InjuriesRestrictionsCompanion toCompanion(bool nullToAbsent) {
    return InjuriesRestrictionsCompanion(
      id: Value(id),
      userProfileId: Value(userProfileId),
      bodyRegion: Value(bodyRegion),
      restrictionType: Value(restrictionType),
      severity: Value(severity),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isActive: Value(isActive),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory InjuriesRestriction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InjuriesRestriction(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String>(json['userProfileId']),
      bodyRegion: serializer.fromJson<String>(json['bodyRegion']),
      restrictionType: serializer.fromJson<String>(json['restrictionType']),
      severity: serializer.fromJson<String>(json['severity']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      startedAt: serializer.fromJson<int?>(json['startedAt']),
      endedAt: serializer.fromJson<int?>(json['endedAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String>(userProfileId),
      'bodyRegion': serializer.toJson<String>(bodyRegion),
      'restrictionType': serializer.toJson<String>(restrictionType),
      'severity': serializer.toJson<String>(severity),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'startedAt': serializer.toJson<int?>(startedAt),
      'endedAt': serializer.toJson<int?>(endedAt),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  InjuriesRestriction copyWith(
          {String? id,
          String? userProfileId,
          String? bodyRegion,
          String? restrictionType,
          String? severity,
          Value<String?> notes = const Value.absent(),
          bool? isActive,
          Value<int?> startedAt = const Value.absent(),
          Value<int?> endedAt = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      InjuriesRestriction(
        id: id ?? this.id,
        userProfileId: userProfileId ?? this.userProfileId,
        bodyRegion: bodyRegion ?? this.bodyRegion,
        restrictionType: restrictionType ?? this.restrictionType,
        severity: severity ?? this.severity,
        notes: notes.present ? notes.value : this.notes,
        isActive: isActive ?? this.isActive,
        startedAt: startedAt.present ? startedAt.value : this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  InjuriesRestriction copyWithCompanion(InjuriesRestrictionsCompanion data) {
    return InjuriesRestriction(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      bodyRegion:
          data.bodyRegion.present ? data.bodyRegion.value : this.bodyRegion,
      restrictionType: data.restrictionType.present
          ? data.restrictionType.value
          : this.restrictionType,
      severity: data.severity.present ? data.severity.value : this.severity,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InjuriesRestriction(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('bodyRegion: $bodyRegion, ')
          ..write('restrictionType: $restrictionType, ')
          ..write('severity: $severity, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userProfileId,
      bodyRegion,
      restrictionType,
      severity,
      notes,
      isActive,
      startedAt,
      endedAt,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InjuriesRestriction &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.bodyRegion == this.bodyRegion &&
          other.restrictionType == this.restrictionType &&
          other.severity == this.severity &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InjuriesRestrictionsCompanion
    extends UpdateCompanion<InjuriesRestriction> {
  final Value<String> id;
  final Value<String> userProfileId;
  final Value<String> bodyRegion;
  final Value<String> restrictionType;
  final Value<String> severity;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<int?> startedAt;
  final Value<int?> endedAt;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const InjuriesRestrictionsCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.bodyRegion = const Value.absent(),
    this.restrictionType = const Value.absent(),
    this.severity = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InjuriesRestrictionsCompanion.insert({
    required String id,
    required String userProfileId,
    required String bodyRegion,
    required String restrictionType,
    required String severity,
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userProfileId = Value(userProfileId),
        bodyRegion = Value(bodyRegion),
        restrictionType = Value(restrictionType),
        severity = Value(severity),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<InjuriesRestriction> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<String>? bodyRegion,
    Expression<String>? restrictionType,
    Expression<String>? severity,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<int>? startedAt,
    Expression<int>? endedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (bodyRegion != null) 'body_region': bodyRegion,
      if (restrictionType != null) 'restriction_type': restrictionType,
      if (severity != null) 'severity': severity,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InjuriesRestrictionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userProfileId,
      Value<String>? bodyRegion,
      Value<String>? restrictionType,
      Value<String>? severity,
      Value<String?>? notes,
      Value<bool>? isActive,
      Value<int?>? startedAt,
      Value<int?>? endedAt,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return InjuriesRestrictionsCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      bodyRegion: bodyRegion ?? this.bodyRegion,
      restrictionType: restrictionType ?? this.restrictionType,
      severity: severity ?? this.severity,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (bodyRegion.present) {
      map['body_region'] = Variable<String>(bodyRegion.value);
    }
    if (restrictionType.present) {
      map['restriction_type'] = Variable<String>(restrictionType.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(endedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InjuriesRestrictionsCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('bodyRegion: $bodyRegion, ')
          ..write('restrictionType: $restrictionType, ')
          ..write('severity: $severity, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ApiKeyStatusMetadataTable extends ApiKeyStatusMetadata
    with TableInfo<$ApiKeyStatusMetadataTable, ApiKeyStatusMetadataData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiKeyStatusMetadataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _providerMeta =
      const VerificationMeta('provider');
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
      'provider', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isConfiguredMeta =
      const VerificationMeta('isConfigured');
  @override
  late final GeneratedColumn<bool> isConfigured = GeneratedColumn<bool>(
      'is_configured', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_configured" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lastValidatedAtMeta =
      const VerificationMeta('lastValidatedAt');
  @override
  late final GeneratedColumn<int> lastValidatedAt = GeneratedColumn<int>(
      'last_validated_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorAtMeta =
      const VerificationMeta('lastErrorAt');
  @override
  late final GeneratedColumn<int> lastErrorAt = GeneratedColumn<int>(
      'last_error_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorMessageMeta =
      const VerificationMeta('lastErrorMessage');
  @override
  late final GeneratedColumn<String> lastErrorMessage = GeneratedColumn<String>(
      'last_error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        provider,
        isConfigured,
        lastValidatedAt,
        lastErrorAt,
        lastErrorMessage,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_key_status_metadata';
  @override
  VerificationContext validateIntegrity(
      Insertable<ApiKeyStatusMetadataData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(_providerMeta,
          provider.isAcceptableOrUnknown(data['provider']!, _providerMeta));
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('is_configured')) {
      context.handle(
          _isConfiguredMeta,
          isConfigured.isAcceptableOrUnknown(
              data['is_configured']!, _isConfiguredMeta));
    }
    if (data.containsKey('last_validated_at')) {
      context.handle(
          _lastValidatedAtMeta,
          lastValidatedAt.isAcceptableOrUnknown(
              data['last_validated_at']!, _lastValidatedAtMeta));
    }
    if (data.containsKey('last_error_at')) {
      context.handle(
          _lastErrorAtMeta,
          lastErrorAt.isAcceptableOrUnknown(
              data['last_error_at']!, _lastErrorAtMeta));
    }
    if (data.containsKey('last_error_message')) {
      context.handle(
          _lastErrorMessageMeta,
          lastErrorMessage.isAcceptableOrUnknown(
              data['last_error_message']!, _lastErrorMessageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {provider},
      ];
  @override
  ApiKeyStatusMetadataData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiKeyStatusMetadataData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      provider: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider'])!,
      isConfigured: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_configured'])!,
      lastValidatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_validated_at']),
      lastErrorAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_error_at']),
      lastErrorMessage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_error_message']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ApiKeyStatusMetadataTable createAlias(String alias) {
    return $ApiKeyStatusMetadataTable(attachedDatabase, alias);
  }
}

class ApiKeyStatusMetadataData extends DataClass
    implements Insertable<ApiKeyStatusMetadataData> {
  final String id;
  final String provider;
  final bool isConfigured;
  final int? lastValidatedAt;
  final int? lastErrorAt;
  final String? lastErrorMessage;
  final int createdAt;
  final int updatedAt;
  const ApiKeyStatusMetadataData(
      {required this.id,
      required this.provider,
      required this.isConfigured,
      this.lastValidatedAt,
      this.lastErrorAt,
      this.lastErrorMessage,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['provider'] = Variable<String>(provider);
    map['is_configured'] = Variable<bool>(isConfigured);
    if (!nullToAbsent || lastValidatedAt != null) {
      map['last_validated_at'] = Variable<int>(lastValidatedAt);
    }
    if (!nullToAbsent || lastErrorAt != null) {
      map['last_error_at'] = Variable<int>(lastErrorAt);
    }
    if (!nullToAbsent || lastErrorMessage != null) {
      map['last_error_message'] = Variable<String>(lastErrorMessage);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ApiKeyStatusMetadataCompanion toCompanion(bool nullToAbsent) {
    return ApiKeyStatusMetadataCompanion(
      id: Value(id),
      provider: Value(provider),
      isConfigured: Value(isConfigured),
      lastValidatedAt: lastValidatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastValidatedAt),
      lastErrorAt: lastErrorAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastErrorAt),
      lastErrorMessage: lastErrorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(lastErrorMessage),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ApiKeyStatusMetadataData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiKeyStatusMetadataData(
      id: serializer.fromJson<String>(json['id']),
      provider: serializer.fromJson<String>(json['provider']),
      isConfigured: serializer.fromJson<bool>(json['isConfigured']),
      lastValidatedAt: serializer.fromJson<int?>(json['lastValidatedAt']),
      lastErrorAt: serializer.fromJson<int?>(json['lastErrorAt']),
      lastErrorMessage: serializer.fromJson<String?>(json['lastErrorMessage']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'provider': serializer.toJson<String>(provider),
      'isConfigured': serializer.toJson<bool>(isConfigured),
      'lastValidatedAt': serializer.toJson<int?>(lastValidatedAt),
      'lastErrorAt': serializer.toJson<int?>(lastErrorAt),
      'lastErrorMessage': serializer.toJson<String?>(lastErrorMessage),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ApiKeyStatusMetadataData copyWith(
          {String? id,
          String? provider,
          bool? isConfigured,
          Value<int?> lastValidatedAt = const Value.absent(),
          Value<int?> lastErrorAt = const Value.absent(),
          Value<String?> lastErrorMessage = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      ApiKeyStatusMetadataData(
        id: id ?? this.id,
        provider: provider ?? this.provider,
        isConfigured: isConfigured ?? this.isConfigured,
        lastValidatedAt: lastValidatedAt.present
            ? lastValidatedAt.value
            : this.lastValidatedAt,
        lastErrorAt: lastErrorAt.present ? lastErrorAt.value : this.lastErrorAt,
        lastErrorMessage: lastErrorMessage.present
            ? lastErrorMessage.value
            : this.lastErrorMessage,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ApiKeyStatusMetadataData copyWithCompanion(
      ApiKeyStatusMetadataCompanion data) {
    return ApiKeyStatusMetadataData(
      id: data.id.present ? data.id.value : this.id,
      provider: data.provider.present ? data.provider.value : this.provider,
      isConfigured: data.isConfigured.present
          ? data.isConfigured.value
          : this.isConfigured,
      lastValidatedAt: data.lastValidatedAt.present
          ? data.lastValidatedAt.value
          : this.lastValidatedAt,
      lastErrorAt:
          data.lastErrorAt.present ? data.lastErrorAt.value : this.lastErrorAt,
      lastErrorMessage: data.lastErrorMessage.present
          ? data.lastErrorMessage.value
          : this.lastErrorMessage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiKeyStatusMetadataData(')
          ..write('id: $id, ')
          ..write('provider: $provider, ')
          ..write('isConfigured: $isConfigured, ')
          ..write('lastValidatedAt: $lastValidatedAt, ')
          ..write('lastErrorAt: $lastErrorAt, ')
          ..write('lastErrorMessage: $lastErrorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, provider, isConfigured, lastValidatedAt,
      lastErrorAt, lastErrorMessage, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiKeyStatusMetadataData &&
          other.id == this.id &&
          other.provider == this.provider &&
          other.isConfigured == this.isConfigured &&
          other.lastValidatedAt == this.lastValidatedAt &&
          other.lastErrorAt == this.lastErrorAt &&
          other.lastErrorMessage == this.lastErrorMessage &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ApiKeyStatusMetadataCompanion
    extends UpdateCompanion<ApiKeyStatusMetadataData> {
  final Value<String> id;
  final Value<String> provider;
  final Value<bool> isConfigured;
  final Value<int?> lastValidatedAt;
  final Value<int?> lastErrorAt;
  final Value<String?> lastErrorMessage;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ApiKeyStatusMetadataCompanion({
    this.id = const Value.absent(),
    this.provider = const Value.absent(),
    this.isConfigured = const Value.absent(),
    this.lastValidatedAt = const Value.absent(),
    this.lastErrorAt = const Value.absent(),
    this.lastErrorMessage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ApiKeyStatusMetadataCompanion.insert({
    required String id,
    required String provider,
    this.isConfigured = const Value.absent(),
    this.lastValidatedAt = const Value.absent(),
    this.lastErrorAt = const Value.absent(),
    this.lastErrorMessage = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        provider = Value(provider),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ApiKeyStatusMetadataData> custom({
    Expression<String>? id,
    Expression<String>? provider,
    Expression<bool>? isConfigured,
    Expression<int>? lastValidatedAt,
    Expression<int>? lastErrorAt,
    Expression<String>? lastErrorMessage,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (provider != null) 'provider': provider,
      if (isConfigured != null) 'is_configured': isConfigured,
      if (lastValidatedAt != null) 'last_validated_at': lastValidatedAt,
      if (lastErrorAt != null) 'last_error_at': lastErrorAt,
      if (lastErrorMessage != null) 'last_error_message': lastErrorMessage,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ApiKeyStatusMetadataCompanion copyWith(
      {Value<String>? id,
      Value<String>? provider,
      Value<bool>? isConfigured,
      Value<int?>? lastValidatedAt,
      Value<int?>? lastErrorAt,
      Value<String?>? lastErrorMessage,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return ApiKeyStatusMetadataCompanion(
      id: id ?? this.id,
      provider: provider ?? this.provider,
      isConfigured: isConfigured ?? this.isConfigured,
      lastValidatedAt: lastValidatedAt ?? this.lastValidatedAt,
      lastErrorAt: lastErrorAt ?? this.lastErrorAt,
      lastErrorMessage: lastErrorMessage ?? this.lastErrorMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (isConfigured.present) {
      map['is_configured'] = Variable<bool>(isConfigured.value);
    }
    if (lastValidatedAt.present) {
      map['last_validated_at'] = Variable<int>(lastValidatedAt.value);
    }
    if (lastErrorAt.present) {
      map['last_error_at'] = Variable<int>(lastErrorAt.value);
    }
    if (lastErrorMessage.present) {
      map['last_error_message'] = Variable<String>(lastErrorMessage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiKeyStatusMetadataCompanion(')
          ..write('id: $id, ')
          ..write('provider: $provider, ')
          ..write('isConfigured: $isConfigured, ')
          ..write('lastValidatedAt: $lastValidatedAt, ')
          ..write('lastErrorAt: $lastErrorAt, ')
          ..write('lastErrorMessage: $lastErrorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExerciseCatalogEntriesTable extends ExerciseCatalogEntries
    with TableInfo<$ExerciseCatalogEntriesTable, ExerciseCatalogEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseCatalogEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 180),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _primaryMuscleMeta =
      const VerificationMeta('primaryMuscle');
  @override
  late final GeneratedColumn<String> primaryMuscle = GeneratedColumn<String>(
      'primary_muscle', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _secondaryMusclesJsonMeta =
      const VerificationMeta('secondaryMusclesJson');
  @override
  late final GeneratedColumn<String> secondaryMusclesJson =
      GeneratedColumn<String>('secondary_muscles_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _equipmentMeta =
      const VerificationMeta('equipment');
  @override
  late final GeneratedColumn<String> equipment = GeneratedColumn<String>(
      'equipment', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _movementPatternMeta =
      const VerificationMeta('movementPattern');
  @override
  late final GeneratedColumn<String> movementPattern = GeneratedColumn<String>(
      'movement_pattern', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, false,
      additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1, maxTextLength: 3000),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _isCustomMeta =
      const VerificationMeta('isCustom');
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
      'is_custom', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_custom" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        slug,
        name,
        primaryMuscle,
        secondaryMusclesJson,
        equipment,
        movementPattern,
        instructions,
        isCustom,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_catalog_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<ExerciseCatalogEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('primary_muscle')) {
      context.handle(
          _primaryMuscleMeta,
          primaryMuscle.isAcceptableOrUnknown(
              data['primary_muscle']!, _primaryMuscleMeta));
    } else if (isInserting) {
      context.missing(_primaryMuscleMeta);
    }
    if (data.containsKey('secondary_muscles_json')) {
      context.handle(
          _secondaryMusclesJsonMeta,
          secondaryMusclesJson.isAcceptableOrUnknown(
              data['secondary_muscles_json']!, _secondaryMusclesJsonMeta));
    } else if (isInserting) {
      context.missing(_secondaryMusclesJsonMeta);
    }
    if (data.containsKey('equipment')) {
      context.handle(_equipmentMeta,
          equipment.isAcceptableOrUnknown(data['equipment']!, _equipmentMeta));
    } else if (isInserting) {
      context.missing(_equipmentMeta);
    }
    if (data.containsKey('movement_pattern')) {
      context.handle(
          _movementPatternMeta,
          movementPattern.isAcceptableOrUnknown(
              data['movement_pattern']!, _movementPatternMeta));
    } else if (isInserting) {
      context.missing(_movementPatternMeta);
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    } else if (isInserting) {
      context.missing(_instructionsMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(_isCustomMeta,
          isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {slug},
      ];
  @override
  ExerciseCatalogEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseCatalogEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      primaryMuscle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}primary_muscle'])!,
      secondaryMusclesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}secondary_muscles_json'])!,
      equipment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}equipment'])!,
      movementPattern: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}movement_pattern'])!,
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions'])!,
      isCustom: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_custom'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ExerciseCatalogEntriesTable createAlias(String alias) {
    return $ExerciseCatalogEntriesTable(attachedDatabase, alias);
  }
}

class ExerciseCatalogEntry extends DataClass
    implements Insertable<ExerciseCatalogEntry> {
  final String id;
  final String slug;
  final String name;
  final String primaryMuscle;
  final String secondaryMusclesJson;
  final String equipment;
  final String movementPattern;
  final String instructions;
  final bool isCustom;
  final int createdAt;
  final int updatedAt;
  const ExerciseCatalogEntry(
      {required this.id,
      required this.slug,
      required this.name,
      required this.primaryMuscle,
      required this.secondaryMusclesJson,
      required this.equipment,
      required this.movementPattern,
      required this.instructions,
      required this.isCustom,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['primary_muscle'] = Variable<String>(primaryMuscle);
    map['secondary_muscles_json'] = Variable<String>(secondaryMusclesJson);
    map['equipment'] = Variable<String>(equipment);
    map['movement_pattern'] = Variable<String>(movementPattern);
    map['instructions'] = Variable<String>(instructions);
    map['is_custom'] = Variable<bool>(isCustom);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ExerciseCatalogEntriesCompanion toCompanion(bool nullToAbsent) {
    return ExerciseCatalogEntriesCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      primaryMuscle: Value(primaryMuscle),
      secondaryMusclesJson: Value(secondaryMusclesJson),
      equipment: Value(equipment),
      movementPattern: Value(movementPattern),
      instructions: Value(instructions),
      isCustom: Value(isCustom),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExerciseCatalogEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseCatalogEntry(
      id: serializer.fromJson<String>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      primaryMuscle: serializer.fromJson<String>(json['primaryMuscle']),
      secondaryMusclesJson:
          serializer.fromJson<String>(json['secondaryMusclesJson']),
      equipment: serializer.fromJson<String>(json['equipment']),
      movementPattern: serializer.fromJson<String>(json['movementPattern']),
      instructions: serializer.fromJson<String>(json['instructions']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'primaryMuscle': serializer.toJson<String>(primaryMuscle),
      'secondaryMusclesJson': serializer.toJson<String>(secondaryMusclesJson),
      'equipment': serializer.toJson<String>(equipment),
      'movementPattern': serializer.toJson<String>(movementPattern),
      'instructions': serializer.toJson<String>(instructions),
      'isCustom': serializer.toJson<bool>(isCustom),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ExerciseCatalogEntry copyWith(
          {String? id,
          String? slug,
          String? name,
          String? primaryMuscle,
          String? secondaryMusclesJson,
          String? equipment,
          String? movementPattern,
          String? instructions,
          bool? isCustom,
          int? createdAt,
          int? updatedAt}) =>
      ExerciseCatalogEntry(
        id: id ?? this.id,
        slug: slug ?? this.slug,
        name: name ?? this.name,
        primaryMuscle: primaryMuscle ?? this.primaryMuscle,
        secondaryMusclesJson: secondaryMusclesJson ?? this.secondaryMusclesJson,
        equipment: equipment ?? this.equipment,
        movementPattern: movementPattern ?? this.movementPattern,
        instructions: instructions ?? this.instructions,
        isCustom: isCustom ?? this.isCustom,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ExerciseCatalogEntry copyWithCompanion(ExerciseCatalogEntriesCompanion data) {
    return ExerciseCatalogEntry(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      primaryMuscle: data.primaryMuscle.present
          ? data.primaryMuscle.value
          : this.primaryMuscle,
      secondaryMusclesJson: data.secondaryMusclesJson.present
          ? data.secondaryMusclesJson.value
          : this.secondaryMusclesJson,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      movementPattern: data.movementPattern.present
          ? data.movementPattern.value
          : this.movementPattern,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseCatalogEntry(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('secondaryMusclesJson: $secondaryMusclesJson, ')
          ..write('equipment: $equipment, ')
          ..write('movementPattern: $movementPattern, ')
          ..write('instructions: $instructions, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      slug,
      name,
      primaryMuscle,
      secondaryMusclesJson,
      equipment,
      movementPattern,
      instructions,
      isCustom,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseCatalogEntry &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.primaryMuscle == this.primaryMuscle &&
          other.secondaryMusclesJson == this.secondaryMusclesJson &&
          other.equipment == this.equipment &&
          other.movementPattern == this.movementPattern &&
          other.instructions == this.instructions &&
          other.isCustom == this.isCustom &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExerciseCatalogEntriesCompanion
    extends UpdateCompanion<ExerciseCatalogEntry> {
  final Value<String> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> primaryMuscle;
  final Value<String> secondaryMusclesJson;
  final Value<String> equipment;
  final Value<String> movementPattern;
  final Value<String> instructions;
  final Value<bool> isCustom;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ExerciseCatalogEntriesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.primaryMuscle = const Value.absent(),
    this.secondaryMusclesJson = const Value.absent(),
    this.equipment = const Value.absent(),
    this.movementPattern = const Value.absent(),
    this.instructions = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciseCatalogEntriesCompanion.insert({
    required String id,
    required String slug,
    required String name,
    required String primaryMuscle,
    required String secondaryMusclesJson,
    required String equipment,
    required String movementPattern,
    required String instructions,
    this.isCustom = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        slug = Value(slug),
        name = Value(name),
        primaryMuscle = Value(primaryMuscle),
        secondaryMusclesJson = Value(secondaryMusclesJson),
        equipment = Value(equipment),
        movementPattern = Value(movementPattern),
        instructions = Value(instructions),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ExerciseCatalogEntry> custom({
    Expression<String>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? primaryMuscle,
    Expression<String>? secondaryMusclesJson,
    Expression<String>? equipment,
    Expression<String>? movementPattern,
    Expression<String>? instructions,
    Expression<bool>? isCustom,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (primaryMuscle != null) 'primary_muscle': primaryMuscle,
      if (secondaryMusclesJson != null)
        'secondary_muscles_json': secondaryMusclesJson,
      if (equipment != null) 'equipment': equipment,
      if (movementPattern != null) 'movement_pattern': movementPattern,
      if (instructions != null) 'instructions': instructions,
      if (isCustom != null) 'is_custom': isCustom,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciseCatalogEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? slug,
      Value<String>? name,
      Value<String>? primaryMuscle,
      Value<String>? secondaryMusclesJson,
      Value<String>? equipment,
      Value<String>? movementPattern,
      Value<String>? instructions,
      Value<bool>? isCustom,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return ExerciseCatalogEntriesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      primaryMuscle: primaryMuscle ?? this.primaryMuscle,
      secondaryMusclesJson: secondaryMusclesJson ?? this.secondaryMusclesJson,
      equipment: equipment ?? this.equipment,
      movementPattern: movementPattern ?? this.movementPattern,
      instructions: instructions ?? this.instructions,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (primaryMuscle.present) {
      map['primary_muscle'] = Variable<String>(primaryMuscle.value);
    }
    if (secondaryMusclesJson.present) {
      map['secondary_muscles_json'] =
          Variable<String>(secondaryMusclesJson.value);
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(equipment.value);
    }
    if (movementPattern.present) {
      map['movement_pattern'] = Variable<String>(movementPattern.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseCatalogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('secondaryMusclesJson: $secondaryMusclesJson, ')
          ..write('equipment: $equipment, ')
          ..write('movementPattern: $movementPattern, ')
          ..write('instructions: $instructions, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE SET NULL'));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
      'started_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<int> endedAt = GeneratedColumn<int>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _sessionTypeMeta =
      const VerificationMeta('sessionType');
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
      'session_type', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _perceivedExertionMeta =
      const VerificationMeta('perceivedExertion');
  @override
  late final GeneratedColumn<int> perceivedExertion = GeneratedColumn<int>(
      'perceived_exertion', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        startedAt,
        endedAt,
        sessionType,
        notes,
        perceivedExertion,
        source,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('session_type')) {
      context.handle(
          _sessionTypeMeta,
          sessionType.isAcceptableOrUnknown(
              data['session_type']!, _sessionTypeMeta));
    } else if (isInserting) {
      context.missing(_sessionTypeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('perceived_exertion')) {
      context.handle(
          _perceivedExertionMeta,
          perceivedExertion.isAcceptableOrUnknown(
              data['perceived_exertion']!, _perceivedExertionMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_profile_id']),
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at'])!,
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ended_at']),
      sessionType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_type'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      perceivedExertion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}perceived_exertion']),
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final String id;
  final String? userProfileId;
  final int startedAt;
  final int? endedAt;
  final String sessionType;
  final String? notes;
  final int? perceivedExertion;
  final String source;
  final int createdAt;
  final int updatedAt;
  const WorkoutSession(
      {required this.id,
      this.userProfileId,
      required this.startedAt,
      this.endedAt,
      required this.sessionType,
      this.notes,
      this.perceivedExertion,
      required this.source,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || userProfileId != null) {
      map['user_profile_id'] = Variable<String>(userProfileId);
    }
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(endedAt);
    }
    map['session_type'] = Variable<String>(sessionType);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || perceivedExertion != null) {
      map['perceived_exertion'] = Variable<int>(perceivedExertion);
    }
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      userProfileId: userProfileId == null && nullToAbsent
          ? const Value.absent()
          : Value(userProfileId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      sessionType: Value(sessionType),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      perceivedExertion: perceivedExertion == null && nullToAbsent
          ? const Value.absent()
          : Value(perceivedExertion),
      source: Value(source),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String?>(json['userProfileId']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      endedAt: serializer.fromJson<int?>(json['endedAt']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      notes: serializer.fromJson<String?>(json['notes']),
      perceivedExertion: serializer.fromJson<int?>(json['perceivedExertion']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String?>(userProfileId),
      'startedAt': serializer.toJson<int>(startedAt),
      'endedAt': serializer.toJson<int?>(endedAt),
      'sessionType': serializer.toJson<String>(sessionType),
      'notes': serializer.toJson<String?>(notes),
      'perceivedExertion': serializer.toJson<int?>(perceivedExertion),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutSession copyWith(
          {String? id,
          Value<String?> userProfileId = const Value.absent(),
          int? startedAt,
          Value<int?> endedAt = const Value.absent(),
          String? sessionType,
          Value<String?> notes = const Value.absent(),
          Value<int?> perceivedExertion = const Value.absent(),
          String? source,
          int? createdAt,
          int? updatedAt}) =>
      WorkoutSession(
        id: id ?? this.id,
        userProfileId:
            userProfileId.present ? userProfileId.value : this.userProfileId,
        startedAt: startedAt ?? this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        sessionType: sessionType ?? this.sessionType,
        notes: notes.present ? notes.value : this.notes,
        perceivedExertion: perceivedExertion.present
            ? perceivedExertion.value
            : this.perceivedExertion,
        source: source ?? this.source,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      sessionType:
          data.sessionType.present ? data.sessionType.value : this.sessionType,
      notes: data.notes.present ? data.notes.value : this.notes,
      perceivedExertion: data.perceivedExertion.present
          ? data.perceivedExertion.value
          : this.perceivedExertion,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('sessionType: $sessionType, ')
          ..write('notes: $notes, ')
          ..write('perceivedExertion: $perceivedExertion, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userProfileId, startedAt, endedAt,
      sessionType, notes, perceivedExertion, source, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.sessionType == this.sessionType &&
          other.notes == this.notes &&
          other.perceivedExertion == this.perceivedExertion &&
          other.source == this.source &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<String> id;
  final Value<String?> userProfileId;
  final Value<int> startedAt;
  final Value<int?> endedAt;
  final Value<String> sessionType;
  final Value<String?> notes;
  final Value<int?> perceivedExertion;
  final Value<String> source;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.notes = const Value.absent(),
    this.perceivedExertion = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    required String id,
    this.userProfileId = const Value.absent(),
    required int startedAt,
    this.endedAt = const Value.absent(),
    required String sessionType,
    this.notes = const Value.absent(),
    this.perceivedExertion = const Value.absent(),
    required String source,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startedAt = Value(startedAt),
        sessionType = Value(sessionType),
        source = Value(source),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkoutSession> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<int>? startedAt,
    Expression<int>? endedAt,
    Expression<String>? sessionType,
    Expression<String>? notes,
    Expression<int>? perceivedExertion,
    Expression<String>? source,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (sessionType != null) 'session_type': sessionType,
      if (notes != null) 'notes': notes,
      if (perceivedExertion != null) 'perceived_exertion': perceivedExertion,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? userProfileId,
      Value<int>? startedAt,
      Value<int?>? endedAt,
      Value<String>? sessionType,
      Value<String?>? notes,
      Value<int?>? perceivedExertion,
      Value<String>? source,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      sessionType: sessionType ?? this.sessionType,
      notes: notes ?? this.notes,
      perceivedExertion: perceivedExertion ?? this.perceivedExertion,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(endedAt.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (perceivedExertion.present) {
      map['perceived_exertion'] = Variable<int>(perceivedExertion.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('sessionType: $sessionType, ')
          ..write('notes: $notes, ')
          ..write('perceivedExertion: $perceivedExertion, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutExercisesTable extends WorkoutExercises
    with TableInfo<$WorkoutExercisesTable, WorkoutExercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workoutSessionIdMeta =
      const VerificationMeta('workoutSessionId');
  @override
  late final GeneratedColumn<String> workoutSessionId = GeneratedColumn<String>(
      'workout_session_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workout_sessions (id) ON DELETE CASCADE'));
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
      'exercise_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES exercise_catalog_entries (id) ON DELETE SET NULL'));
  static const VerificationMeta _exerciseNameOverrideMeta =
      const VerificationMeta('exerciseNameOverride');
  @override
  late final GeneratedColumn<String> exerciseNameOverride =
      GeneratedColumn<String>('exercise_name_override', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workoutSessionId,
        exerciseId,
        exerciseNameOverride,
        orderIndex,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_exercises';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutExercise> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_session_id')) {
      context.handle(
          _workoutSessionIdMeta,
          workoutSessionId.isAcceptableOrUnknown(
              data['workout_session_id']!, _workoutSessionIdMeta));
    } else if (isInserting) {
      context.missing(_workoutSessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    }
    if (data.containsKey('exercise_name_override')) {
      context.handle(
          _exerciseNameOverrideMeta,
          exerciseNameOverride.isAcceptableOrUnknown(
              data['exercise_name_override']!, _exerciseNameOverrideMeta));
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutExercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutExercise(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workoutSessionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}workout_session_id'])!,
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_id']),
      exerciseNameOverride: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}exercise_name_override']),
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkoutExercisesTable createAlias(String alias) {
    return $WorkoutExercisesTable(attachedDatabase, alias);
  }
}

class WorkoutExercise extends DataClass implements Insertable<WorkoutExercise> {
  final String id;
  final String workoutSessionId;
  final String? exerciseId;
  final String? exerciseNameOverride;
  final int orderIndex;
  final String? notes;
  final int createdAt;
  final int updatedAt;
  const WorkoutExercise(
      {required this.id,
      required this.workoutSessionId,
      this.exerciseId,
      this.exerciseNameOverride,
      required this.orderIndex,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_session_id'] = Variable<String>(workoutSessionId);
    if (!nullToAbsent || exerciseId != null) {
      map['exercise_id'] = Variable<String>(exerciseId);
    }
    if (!nullToAbsent || exerciseNameOverride != null) {
      map['exercise_name_override'] = Variable<String>(exerciseNameOverride);
    }
    map['order_index'] = Variable<int>(orderIndex);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutExercisesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutExercisesCompanion(
      id: Value(id),
      workoutSessionId: Value(workoutSessionId),
      exerciseId: exerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseId),
      exerciseNameOverride: exerciseNameOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseNameOverride),
      orderIndex: Value(orderIndex),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutExercise.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutExercise(
      id: serializer.fromJson<String>(json['id']),
      workoutSessionId: serializer.fromJson<String>(json['workoutSessionId']),
      exerciseId: serializer.fromJson<String?>(json['exerciseId']),
      exerciseNameOverride:
          serializer.fromJson<String?>(json['exerciseNameOverride']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutSessionId': serializer.toJson<String>(workoutSessionId),
      'exerciseId': serializer.toJson<String?>(exerciseId),
      'exerciseNameOverride': serializer.toJson<String?>(exerciseNameOverride),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutExercise copyWith(
          {String? id,
          String? workoutSessionId,
          Value<String?> exerciseId = const Value.absent(),
          Value<String?> exerciseNameOverride = const Value.absent(),
          int? orderIndex,
          Value<String?> notes = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      WorkoutExercise(
        id: id ?? this.id,
        workoutSessionId: workoutSessionId ?? this.workoutSessionId,
        exerciseId: exerciseId.present ? exerciseId.value : this.exerciseId,
        exerciseNameOverride: exerciseNameOverride.present
            ? exerciseNameOverride.value
            : this.exerciseNameOverride,
        orderIndex: orderIndex ?? this.orderIndex,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkoutExercise copyWithCompanion(WorkoutExercisesCompanion data) {
    return WorkoutExercise(
      id: data.id.present ? data.id.value : this.id,
      workoutSessionId: data.workoutSessionId.present
          ? data.workoutSessionId.value
          : this.workoutSessionId,
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      exerciseNameOverride: data.exerciseNameOverride.present
          ? data.exerciseNameOverride.value
          : this.exerciseNameOverride,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercise(')
          ..write('id: $id, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseNameOverride: $exerciseNameOverride, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workoutSessionId, exerciseId,
      exerciseNameOverride, orderIndex, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutExercise &&
          other.id == this.id &&
          other.workoutSessionId == this.workoutSessionId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseNameOverride == this.exerciseNameOverride &&
          other.orderIndex == this.orderIndex &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutExercisesCompanion extends UpdateCompanion<WorkoutExercise> {
  final Value<String> id;
  final Value<String> workoutSessionId;
  final Value<String?> exerciseId;
  final Value<String?> exerciseNameOverride;
  final Value<int> orderIndex;
  final Value<String?> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutExercisesCompanion({
    this.id = const Value.absent(),
    this.workoutSessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseNameOverride = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutExercisesCompanion.insert({
    required String id,
    required String workoutSessionId,
    this.exerciseId = const Value.absent(),
    this.exerciseNameOverride = const Value.absent(),
    required int orderIndex,
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workoutSessionId = Value(workoutSessionId),
        orderIndex = Value(orderIndex),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkoutExercise> custom({
    Expression<String>? id,
    Expression<String>? workoutSessionId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseNameOverride,
    Expression<int>? orderIndex,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutSessionId != null) 'workout_session_id': workoutSessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseNameOverride != null)
        'exercise_name_override': exerciseNameOverride,
      if (orderIndex != null) 'order_index': orderIndex,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutExercisesCompanion copyWith(
      {Value<String>? id,
      Value<String>? workoutSessionId,
      Value<String?>? exerciseId,
      Value<String?>? exerciseNameOverride,
      Value<int>? orderIndex,
      Value<String?>? notes,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return WorkoutExercisesCompanion(
      id: id ?? this.id,
      workoutSessionId: workoutSessionId ?? this.workoutSessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseNameOverride: exerciseNameOverride ?? this.exerciseNameOverride,
      orderIndex: orderIndex ?? this.orderIndex,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutSessionId.present) {
      map['workout_session_id'] = Variable<String>(workoutSessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseNameOverride.present) {
      map['exercise_name_override'] =
          Variable<String>(exerciseNameOverride.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercisesCompanion(')
          ..write('id: $id, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseNameOverride: $exerciseNameOverride, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetsTable extends WorkoutSets
    with TableInfo<$WorkoutSetsTable, WorkoutSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _workoutExerciseIdMeta =
      const VerificationMeta('workoutExerciseId');
  @override
  late final GeneratedColumn<String> workoutExerciseId =
      GeneratedColumn<String>('workout_exercise_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES workout_exercises (id) ON DELETE CASCADE'));
  static const VerificationMeta _setIndexMeta =
      const VerificationMeta('setIndex');
  @override
  late final GeneratedColumn<int> setIndex = GeneratedColumn<int>(
      'set_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
      'reps', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _weightKgMeta =
      const VerificationMeta('weightKg');
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
      'weight_kg', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _distanceMetersMeta =
      const VerificationMeta('distanceMeters');
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
      'distance_meters', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _restSecondsMeta =
      const VerificationMeta('restSeconds');
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
      'rest_seconds', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<double> rpe = GeneratedColumn<double>(
      'rpe', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _isWarmupMeta =
      const VerificationMeta('isWarmup');
  @override
  late final GeneratedColumn<bool> isWarmup = GeneratedColumn<bool>(
      'is_warmup', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_warmup" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        workoutExerciseId,
        setIndex,
        reps,
        weightKg,
        durationSeconds,
        distanceMeters,
        restSeconds,
        rpe,
        isWarmup,
        completedAt,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sets';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutSet> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_exercise_id')) {
      context.handle(
          _workoutExerciseIdMeta,
          workoutExerciseId.isAcceptableOrUnknown(
              data['workout_exercise_id']!, _workoutExerciseIdMeta));
    } else if (isInserting) {
      context.missing(_workoutExerciseIdMeta);
    }
    if (data.containsKey('set_index')) {
      context.handle(_setIndexMeta,
          setIndex.isAcceptableOrUnknown(data['set_index']!, _setIndexMeta));
    } else if (isInserting) {
      context.missing(_setIndexMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('weight_kg')) {
      context.handle(_weightKgMeta,
          weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta));
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
          _distanceMetersMeta,
          distanceMeters.isAcceptableOrUnknown(
              data['distance_meters']!, _distanceMetersMeta));
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
          _restSecondsMeta,
          restSeconds.isAcceptableOrUnknown(
              data['rest_seconds']!, _restSecondsMeta));
    }
    if (data.containsKey('rpe')) {
      context.handle(
          _rpeMeta, rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta));
    }
    if (data.containsKey('is_warmup')) {
      context.handle(_isWarmupMeta,
          isWarmup.isAcceptableOrUnknown(data['is_warmup']!, _isWarmupMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSet(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workoutExerciseId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}workout_exercise_id'])!,
      setIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}set_index'])!,
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps']),
      weightKg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_kg']),
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds']),
      distanceMeters: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}distance_meters']),
      restSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rest_seconds']),
      rpe: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rpe']),
      isWarmup: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_warmup'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}completed_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WorkoutSetsTable createAlias(String alias) {
    return $WorkoutSetsTable(attachedDatabase, alias);
  }
}

class WorkoutSet extends DataClass implements Insertable<WorkoutSet> {
  final String id;
  final String workoutExerciseId;
  final int setIndex;
  final int? reps;
  final double? weightKg;
  final int? durationSeconds;
  final double? distanceMeters;
  final int? restSeconds;
  final double? rpe;
  final bool isWarmup;
  final int? completedAt;
  final int createdAt;
  final int updatedAt;
  const WorkoutSet(
      {required this.id,
      required this.workoutExerciseId,
      required this.setIndex,
      this.reps,
      this.weightKg,
      this.durationSeconds,
      this.distanceMeters,
      this.restSeconds,
      this.rpe,
      required this.isWarmup,
      this.completedAt,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_exercise_id'] = Variable<String>(workoutExerciseId);
    map['set_index'] = Variable<int>(setIndex);
    if (!nullToAbsent || reps != null) {
      map['reps'] = Variable<int>(reps);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<double>(distanceMeters);
    }
    if (!nullToAbsent || restSeconds != null) {
      map['rest_seconds'] = Variable<int>(restSeconds);
    }
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<double>(rpe);
    }
    map['is_warmup'] = Variable<bool>(isWarmup);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<int>(completedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetsCompanion(
      id: Value(id),
      workoutExerciseId: Value(workoutExerciseId),
      setIndex: Value(setIndex),
      reps: reps == null && nullToAbsent ? const Value.absent() : Value(reps),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
      restSeconds: restSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(restSeconds),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      isWarmup: Value(isWarmup),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutSet.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSet(
      id: serializer.fromJson<String>(json['id']),
      workoutExerciseId: serializer.fromJson<String>(json['workoutExerciseId']),
      setIndex: serializer.fromJson<int>(json['setIndex']),
      reps: serializer.fromJson<int?>(json['reps']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      distanceMeters: serializer.fromJson<double?>(json['distanceMeters']),
      restSeconds: serializer.fromJson<int?>(json['restSeconds']),
      rpe: serializer.fromJson<double?>(json['rpe']),
      isWarmup: serializer.fromJson<bool>(json['isWarmup']),
      completedAt: serializer.fromJson<int?>(json['completedAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutExerciseId': serializer.toJson<String>(workoutExerciseId),
      'setIndex': serializer.toJson<int>(setIndex),
      'reps': serializer.toJson<int?>(reps),
      'weightKg': serializer.toJson<double?>(weightKg),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'distanceMeters': serializer.toJson<double?>(distanceMeters),
      'restSeconds': serializer.toJson<int?>(restSeconds),
      'rpe': serializer.toJson<double?>(rpe),
      'isWarmup': serializer.toJson<bool>(isWarmup),
      'completedAt': serializer.toJson<int?>(completedAt),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutSet copyWith(
          {String? id,
          String? workoutExerciseId,
          int? setIndex,
          Value<int?> reps = const Value.absent(),
          Value<double?> weightKg = const Value.absent(),
          Value<int?> durationSeconds = const Value.absent(),
          Value<double?> distanceMeters = const Value.absent(),
          Value<int?> restSeconds = const Value.absent(),
          Value<double?> rpe = const Value.absent(),
          bool? isWarmup,
          Value<int?> completedAt = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      WorkoutSet(
        id: id ?? this.id,
        workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
        setIndex: setIndex ?? this.setIndex,
        reps: reps.present ? reps.value : this.reps,
        weightKg: weightKg.present ? weightKg.value : this.weightKg,
        durationSeconds: durationSeconds.present
            ? durationSeconds.value
            : this.durationSeconds,
        distanceMeters:
            distanceMeters.present ? distanceMeters.value : this.distanceMeters,
        restSeconds: restSeconds.present ? restSeconds.value : this.restSeconds,
        rpe: rpe.present ? rpe.value : this.rpe,
        isWarmup: isWarmup ?? this.isWarmup,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WorkoutSet copyWithCompanion(WorkoutSetsCompanion data) {
    return WorkoutSet(
      id: data.id.present ? data.id.value : this.id,
      workoutExerciseId: data.workoutExerciseId.present
          ? data.workoutExerciseId.value
          : this.workoutExerciseId,
      setIndex: data.setIndex.present ? data.setIndex.value : this.setIndex,
      reps: data.reps.present ? data.reps.value : this.reps,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      restSeconds:
          data.restSeconds.present ? data.restSeconds.value : this.restSeconds,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      isWarmup: data.isWarmup.present ? data.isWarmup.value : this.isWarmup,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSet(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('rpe: $rpe, ')
          ..write('isWarmup: $isWarmup, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      workoutExerciseId,
      setIndex,
      reps,
      weightKg,
      durationSeconds,
      distanceMeters,
      restSeconds,
      rpe,
      isWarmup,
      completedAt,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSet &&
          other.id == this.id &&
          other.workoutExerciseId == this.workoutExerciseId &&
          other.setIndex == this.setIndex &&
          other.reps == this.reps &&
          other.weightKg == this.weightKg &&
          other.durationSeconds == this.durationSeconds &&
          other.distanceMeters == this.distanceMeters &&
          other.restSeconds == this.restSeconds &&
          other.rpe == this.rpe &&
          other.isWarmup == this.isWarmup &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutSetsCompanion extends UpdateCompanion<WorkoutSet> {
  final Value<String> id;
  final Value<String> workoutExerciseId;
  final Value<int> setIndex;
  final Value<int?> reps;
  final Value<double?> weightKg;
  final Value<int?> durationSeconds;
  final Value<double?> distanceMeters;
  final Value<int?> restSeconds;
  final Value<double?> rpe;
  final Value<bool> isWarmup;
  final Value<int?> completedAt;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.workoutExerciseId = const Value.absent(),
    this.setIndex = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.rpe = const Value.absent(),
    this.isWarmup = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSetsCompanion.insert({
    required String id,
    required String workoutExerciseId,
    required int setIndex,
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.rpe = const Value.absent(),
    this.isWarmup = const Value.absent(),
    this.completedAt = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        workoutExerciseId = Value(workoutExerciseId),
        setIndex = Value(setIndex),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<WorkoutSet> custom({
    Expression<String>? id,
    Expression<String>? workoutExerciseId,
    Expression<int>? setIndex,
    Expression<int>? reps,
    Expression<double>? weightKg,
    Expression<int>? durationSeconds,
    Expression<double>? distanceMeters,
    Expression<int>? restSeconds,
    Expression<double>? rpe,
    Expression<bool>? isWarmup,
    Expression<int>? completedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutExerciseId != null) 'workout_exercise_id': workoutExerciseId,
      if (setIndex != null) 'set_index': setIndex,
      if (reps != null) 'reps': reps,
      if (weightKg != null) 'weight_kg': weightKg,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (rpe != null) 'rpe': rpe,
      if (isWarmup != null) 'is_warmup': isWarmup,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSetsCompanion copyWith(
      {Value<String>? id,
      Value<String>? workoutExerciseId,
      Value<int>? setIndex,
      Value<int?>? reps,
      Value<double?>? weightKg,
      Value<int?>? durationSeconds,
      Value<double?>? distanceMeters,
      Value<int?>? restSeconds,
      Value<double?>? rpe,
      Value<bool>? isWarmup,
      Value<int?>? completedAt,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return WorkoutSetsCompanion(
      id: id ?? this.id,
      workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
      setIndex: setIndex ?? this.setIndex,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      restSeconds: restSeconds ?? this.restSeconds,
      rpe: rpe ?? this.rpe,
      isWarmup: isWarmup ?? this.isWarmup,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutExerciseId.present) {
      map['workout_exercise_id'] = Variable<String>(workoutExerciseId.value);
    }
    if (setIndex.present) {
      map['set_index'] = Variable<int>(setIndex.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<double>(rpe.value);
    }
    if (isWarmup.present) {
      map['is_warmup'] = Variable<bool>(isWarmup.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('setIndex: $setIndex, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('rpe: $rpe, ')
          ..write('isWarmup: $isWarmup, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecommendationHistoryEntriesTable extends RecommendationHistoryEntries
    with
        TableInfo<$RecommendationHistoryEntriesTable,
            RecommendationHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationHistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE SET NULL'));
  static const VerificationMeta _workoutSessionIdMeta =
      const VerificationMeta('workoutSessionId');
  @override
  late final GeneratedColumn<String> workoutSessionId = GeneratedColumn<String>(
      'workout_session_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workout_sessions (id) ON DELETE SET NULL'));
  static const VerificationMeta _modelNameMeta =
      const VerificationMeta('modelName');
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
      'model_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _promptVersionMeta =
      const VerificationMeta('promptVersion');
  @override
  late final GeneratedColumn<String> promptVersion = GeneratedColumn<String>(
      'prompt_version', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _inputSummaryMeta =
      const VerificationMeta('inputSummary');
  @override
  late final GeneratedColumn<String> inputSummary = GeneratedColumn<String>(
      'input_summary', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _recommendationJsonMeta =
      const VerificationMeta('recommendationJson');
  @override
  late final GeneratedColumn<String> recommendationJson =
      GeneratedColumn<String>('recommendation_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rationaleMeta =
      const VerificationMeta('rationale');
  @override
  late final GeneratedColumn<String> rationale = GeneratedColumn<String>(
      'rationale', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _acceptedMeta =
      const VerificationMeta('accepted');
  @override
  late final GeneratedColumn<bool> accepted = GeneratedColumn<bool>(
      'accepted', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("accepted" IN (0, 1))'));
  static const VerificationMeta _feedbackMeta =
      const VerificationMeta('feedback');
  @override
  late final GeneratedColumn<String> feedback = GeneratedColumn<String>(
      'feedback', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        workoutSessionId,
        modelName,
        promptVersion,
        inputSummary,
        recommendationJson,
        rationale,
        accepted,
        feedback,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendation_history_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<RecommendationHistoryEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    }
    if (data.containsKey('workout_session_id')) {
      context.handle(
          _workoutSessionIdMeta,
          workoutSessionId.isAcceptableOrUnknown(
              data['workout_session_id']!, _workoutSessionIdMeta));
    }
    if (data.containsKey('model_name')) {
      context.handle(_modelNameMeta,
          modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta));
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('prompt_version')) {
      context.handle(
          _promptVersionMeta,
          promptVersion.isAcceptableOrUnknown(
              data['prompt_version']!, _promptVersionMeta));
    }
    if (data.containsKey('input_summary')) {
      context.handle(
          _inputSummaryMeta,
          inputSummary.isAcceptableOrUnknown(
              data['input_summary']!, _inputSummaryMeta));
    }
    if (data.containsKey('recommendation_json')) {
      context.handle(
          _recommendationJsonMeta,
          recommendationJson.isAcceptableOrUnknown(
              data['recommendation_json']!, _recommendationJsonMeta));
    } else if (isInserting) {
      context.missing(_recommendationJsonMeta);
    }
    if (data.containsKey('rationale')) {
      context.handle(_rationaleMeta,
          rationale.isAcceptableOrUnknown(data['rationale']!, _rationaleMeta));
    }
    if (data.containsKey('accepted')) {
      context.handle(_acceptedMeta,
          accepted.isAcceptableOrUnknown(data['accepted']!, _acceptedMeta));
    }
    if (data.containsKey('feedback')) {
      context.handle(_feedbackMeta,
          feedback.isAcceptableOrUnknown(data['feedback']!, _feedbackMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationHistoryEntry map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationHistoryEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_profile_id']),
      workoutSessionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}workout_session_id']),
      modelName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_name'])!,
      promptVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prompt_version']),
      inputSummary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}input_summary']),
      recommendationJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}recommendation_json'])!,
      rationale: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rationale']),
      accepted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}accepted']),
      feedback: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}feedback']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RecommendationHistoryEntriesTable createAlias(String alias) {
    return $RecommendationHistoryEntriesTable(attachedDatabase, alias);
  }
}

class RecommendationHistoryEntry extends DataClass
    implements Insertable<RecommendationHistoryEntry> {
  final String id;
  final String? userProfileId;
  final String? workoutSessionId;
  final String modelName;
  final String? promptVersion;
  final String? inputSummary;
  final String recommendationJson;
  final String? rationale;
  final bool? accepted;
  final String? feedback;
  final int createdAt;
  final int updatedAt;
  const RecommendationHistoryEntry(
      {required this.id,
      this.userProfileId,
      this.workoutSessionId,
      required this.modelName,
      this.promptVersion,
      this.inputSummary,
      required this.recommendationJson,
      this.rationale,
      this.accepted,
      this.feedback,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || userProfileId != null) {
      map['user_profile_id'] = Variable<String>(userProfileId);
    }
    if (!nullToAbsent || workoutSessionId != null) {
      map['workout_session_id'] = Variable<String>(workoutSessionId);
    }
    map['model_name'] = Variable<String>(modelName);
    if (!nullToAbsent || promptVersion != null) {
      map['prompt_version'] = Variable<String>(promptVersion);
    }
    if (!nullToAbsent || inputSummary != null) {
      map['input_summary'] = Variable<String>(inputSummary);
    }
    map['recommendation_json'] = Variable<String>(recommendationJson);
    if (!nullToAbsent || rationale != null) {
      map['rationale'] = Variable<String>(rationale);
    }
    if (!nullToAbsent || accepted != null) {
      map['accepted'] = Variable<bool>(accepted);
    }
    if (!nullToAbsent || feedback != null) {
      map['feedback'] = Variable<String>(feedback);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  RecommendationHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return RecommendationHistoryEntriesCompanion(
      id: Value(id),
      userProfileId: userProfileId == null && nullToAbsent
          ? const Value.absent()
          : Value(userProfileId),
      workoutSessionId: workoutSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(workoutSessionId),
      modelName: Value(modelName),
      promptVersion: promptVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(promptVersion),
      inputSummary: inputSummary == null && nullToAbsent
          ? const Value.absent()
          : Value(inputSummary),
      recommendationJson: Value(recommendationJson),
      rationale: rationale == null && nullToAbsent
          ? const Value.absent()
          : Value(rationale),
      accepted: accepted == null && nullToAbsent
          ? const Value.absent()
          : Value(accepted),
      feedback: feedback == null && nullToAbsent
          ? const Value.absent()
          : Value(feedback),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RecommendationHistoryEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationHistoryEntry(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String?>(json['userProfileId']),
      workoutSessionId: serializer.fromJson<String?>(json['workoutSessionId']),
      modelName: serializer.fromJson<String>(json['modelName']),
      promptVersion: serializer.fromJson<String?>(json['promptVersion']),
      inputSummary: serializer.fromJson<String?>(json['inputSummary']),
      recommendationJson:
          serializer.fromJson<String>(json['recommendationJson']),
      rationale: serializer.fromJson<String?>(json['rationale']),
      accepted: serializer.fromJson<bool?>(json['accepted']),
      feedback: serializer.fromJson<String?>(json['feedback']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String?>(userProfileId),
      'workoutSessionId': serializer.toJson<String?>(workoutSessionId),
      'modelName': serializer.toJson<String>(modelName),
      'promptVersion': serializer.toJson<String?>(promptVersion),
      'inputSummary': serializer.toJson<String?>(inputSummary),
      'recommendationJson': serializer.toJson<String>(recommendationJson),
      'rationale': serializer.toJson<String?>(rationale),
      'accepted': serializer.toJson<bool?>(accepted),
      'feedback': serializer.toJson<String?>(feedback),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  RecommendationHistoryEntry copyWith(
          {String? id,
          Value<String?> userProfileId = const Value.absent(),
          Value<String?> workoutSessionId = const Value.absent(),
          String? modelName,
          Value<String?> promptVersion = const Value.absent(),
          Value<String?> inputSummary = const Value.absent(),
          String? recommendationJson,
          Value<String?> rationale = const Value.absent(),
          Value<bool?> accepted = const Value.absent(),
          Value<String?> feedback = const Value.absent(),
          int? createdAt,
          int? updatedAt}) =>
      RecommendationHistoryEntry(
        id: id ?? this.id,
        userProfileId:
            userProfileId.present ? userProfileId.value : this.userProfileId,
        workoutSessionId: workoutSessionId.present
            ? workoutSessionId.value
            : this.workoutSessionId,
        modelName: modelName ?? this.modelName,
        promptVersion:
            promptVersion.present ? promptVersion.value : this.promptVersion,
        inputSummary:
            inputSummary.present ? inputSummary.value : this.inputSummary,
        recommendationJson: recommendationJson ?? this.recommendationJson,
        rationale: rationale.present ? rationale.value : this.rationale,
        accepted: accepted.present ? accepted.value : this.accepted,
        feedback: feedback.present ? feedback.value : this.feedback,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  RecommendationHistoryEntry copyWithCompanion(
      RecommendationHistoryEntriesCompanion data) {
    return RecommendationHistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      workoutSessionId: data.workoutSessionId.present
          ? data.workoutSessionId.value
          : this.workoutSessionId,
      modelName: data.modelName.present ? data.modelName.value : this.modelName,
      promptVersion: data.promptVersion.present
          ? data.promptVersion.value
          : this.promptVersion,
      inputSummary: data.inputSummary.present
          ? data.inputSummary.value
          : this.inputSummary,
      recommendationJson: data.recommendationJson.present
          ? data.recommendationJson.value
          : this.recommendationJson,
      rationale: data.rationale.present ? data.rationale.value : this.rationale,
      accepted: data.accepted.present ? data.accepted.value : this.accepted,
      feedback: data.feedback.present ? data.feedback.value : this.feedback,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationHistoryEntry(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('modelName: $modelName, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputSummary: $inputSummary, ')
          ..write('recommendationJson: $recommendationJson, ')
          ..write('rationale: $rationale, ')
          ..write('accepted: $accepted, ')
          ..write('feedback: $feedback, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userProfileId,
      workoutSessionId,
      modelName,
      promptVersion,
      inputSummary,
      recommendationJson,
      rationale,
      accepted,
      feedback,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationHistoryEntry &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.workoutSessionId == this.workoutSessionId &&
          other.modelName == this.modelName &&
          other.promptVersion == this.promptVersion &&
          other.inputSummary == this.inputSummary &&
          other.recommendationJson == this.recommendationJson &&
          other.rationale == this.rationale &&
          other.accepted == this.accepted &&
          other.feedback == this.feedback &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RecommendationHistoryEntriesCompanion
    extends UpdateCompanion<RecommendationHistoryEntry> {
  final Value<String> id;
  final Value<String?> userProfileId;
  final Value<String?> workoutSessionId;
  final Value<String> modelName;
  final Value<String?> promptVersion;
  final Value<String?> inputSummary;
  final Value<String> recommendationJson;
  final Value<String?> rationale;
  final Value<bool?> accepted;
  final Value<String?> feedback;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const RecommendationHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.workoutSessionId = const Value.absent(),
    this.modelName = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.inputSummary = const Value.absent(),
    this.recommendationJson = const Value.absent(),
    this.rationale = const Value.absent(),
    this.accepted = const Value.absent(),
    this.feedback = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecommendationHistoryEntriesCompanion.insert({
    required String id,
    this.userProfileId = const Value.absent(),
    this.workoutSessionId = const Value.absent(),
    required String modelName,
    this.promptVersion = const Value.absent(),
    this.inputSummary = const Value.absent(),
    required String recommendationJson,
    this.rationale = const Value.absent(),
    this.accepted = const Value.absent(),
    this.feedback = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        modelName = Value(modelName),
        recommendationJson = Value(recommendationJson),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<RecommendationHistoryEntry> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<String>? workoutSessionId,
    Expression<String>? modelName,
    Expression<String>? promptVersion,
    Expression<String>? inputSummary,
    Expression<String>? recommendationJson,
    Expression<String>? rationale,
    Expression<bool>? accepted,
    Expression<String>? feedback,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (workoutSessionId != null) 'workout_session_id': workoutSessionId,
      if (modelName != null) 'model_name': modelName,
      if (promptVersion != null) 'prompt_version': promptVersion,
      if (inputSummary != null) 'input_summary': inputSummary,
      if (recommendationJson != null) 'recommendation_json': recommendationJson,
      if (rationale != null) 'rationale': rationale,
      if (accepted != null) 'accepted': accepted,
      if (feedback != null) 'feedback': feedback,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecommendationHistoryEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? userProfileId,
      Value<String?>? workoutSessionId,
      Value<String>? modelName,
      Value<String?>? promptVersion,
      Value<String?>? inputSummary,
      Value<String>? recommendationJson,
      Value<String?>? rationale,
      Value<bool?>? accepted,
      Value<String?>? feedback,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return RecommendationHistoryEntriesCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      workoutSessionId: workoutSessionId ?? this.workoutSessionId,
      modelName: modelName ?? this.modelName,
      promptVersion: promptVersion ?? this.promptVersion,
      inputSummary: inputSummary ?? this.inputSummary,
      recommendationJson: recommendationJson ?? this.recommendationJson,
      rationale: rationale ?? this.rationale,
      accepted: accepted ?? this.accepted,
      feedback: feedback ?? this.feedback,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (workoutSessionId.present) {
      map['workout_session_id'] = Variable<String>(workoutSessionId.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (promptVersion.present) {
      map['prompt_version'] = Variable<String>(promptVersion.value);
    }
    if (inputSummary.present) {
      map['input_summary'] = Variable<String>(inputSummary.value);
    }
    if (recommendationJson.present) {
      map['recommendation_json'] = Variable<String>(recommendationJson.value);
    }
    if (rationale.present) {
      map['rationale'] = Variable<String>(rationale.value);
    }
    if (accepted.present) {
      map['accepted'] = Variable<bool>(accepted.value);
    }
    if (feedback.present) {
      map['feedback'] = Variable<String>(feedback.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('modelName: $modelName, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputSummary: $inputSummary, ')
          ..write('recommendationJson: $recommendationJson, ')
          ..write('rationale: $rationale, ')
          ..write('accepted: $accepted, ')
          ..write('feedback: $feedback, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiChatSessionsTable extends AiChatSessions
    with TableInfo<$AiChatSessionsTable, AiChatSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiChatSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE SET NULL'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 180),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _contextWorkoutSessionIdMeta =
      const VerificationMeta('contextWorkoutSessionId');
  @override
  late final GeneratedColumn<String> contextWorkoutSessionId =
      GeneratedColumn<String>('context_workout_session_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES workout_sessions (id) ON DELETE SET NULL'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<int> archivedAt = GeneratedColumn<int>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        title,
        contextWorkoutSessionId,
        createdAt,
        updatedAt,
        archivedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_chat_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<AiChatSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('context_workout_session_id')) {
      context.handle(
          _contextWorkoutSessionIdMeta,
          contextWorkoutSessionId.isAcceptableOrUnknown(
              data['context_workout_session_id']!,
              _contextWorkoutSessionIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiChatSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiChatSession(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_profile_id']),
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      contextWorkoutSessionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}context_workout_session_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $AiChatSessionsTable createAlias(String alias) {
    return $AiChatSessionsTable(attachedDatabase, alias);
  }
}

class AiChatSession extends DataClass implements Insertable<AiChatSession> {
  final String id;
  final String? userProfileId;
  final String title;
  final String? contextWorkoutSessionId;
  final int createdAt;
  final int updatedAt;
  final int? archivedAt;
  const AiChatSession(
      {required this.id,
      this.userProfileId,
      required this.title,
      this.contextWorkoutSessionId,
      required this.createdAt,
      required this.updatedAt,
      this.archivedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || userProfileId != null) {
      map['user_profile_id'] = Variable<String>(userProfileId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || contextWorkoutSessionId != null) {
      map['context_workout_session_id'] =
          Variable<String>(contextWorkoutSessionId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<int>(archivedAt);
    }
    return map;
  }

  AiChatSessionsCompanion toCompanion(bool nullToAbsent) {
    return AiChatSessionsCompanion(
      id: Value(id),
      userProfileId: userProfileId == null && nullToAbsent
          ? const Value.absent()
          : Value(userProfileId),
      title: Value(title),
      contextWorkoutSessionId: contextWorkoutSessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(contextWorkoutSessionId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory AiChatSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiChatSession(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String?>(json['userProfileId']),
      title: serializer.fromJson<String>(json['title']),
      contextWorkoutSessionId:
          serializer.fromJson<String?>(json['contextWorkoutSessionId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      archivedAt: serializer.fromJson<int?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String?>(userProfileId),
      'title': serializer.toJson<String>(title),
      'contextWorkoutSessionId':
          serializer.toJson<String?>(contextWorkoutSessionId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'archivedAt': serializer.toJson<int?>(archivedAt),
    };
  }

  AiChatSession copyWith(
          {String? id,
          Value<String?> userProfileId = const Value.absent(),
          String? title,
          Value<String?> contextWorkoutSessionId = const Value.absent(),
          int? createdAt,
          int? updatedAt,
          Value<int?> archivedAt = const Value.absent()}) =>
      AiChatSession(
        id: id ?? this.id,
        userProfileId:
            userProfileId.present ? userProfileId.value : this.userProfileId,
        title: title ?? this.title,
        contextWorkoutSessionId: contextWorkoutSessionId.present
            ? contextWorkoutSessionId.value
            : this.contextWorkoutSessionId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
      );
  AiChatSession copyWithCompanion(AiChatSessionsCompanion data) {
    return AiChatSession(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      title: data.title.present ? data.title.value : this.title,
      contextWorkoutSessionId: data.contextWorkoutSessionId.present
          ? data.contextWorkoutSessionId.value
          : this.contextWorkoutSessionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiChatSession(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('title: $title, ')
          ..write('contextWorkoutSessionId: $contextWorkoutSessionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userProfileId, title,
      contextWorkoutSessionId, createdAt, updatedAt, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiChatSession &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.title == this.title &&
          other.contextWorkoutSessionId == this.contextWorkoutSessionId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.archivedAt == this.archivedAt);
}

class AiChatSessionsCompanion extends UpdateCompanion<AiChatSession> {
  final Value<String> id;
  final Value<String?> userProfileId;
  final Value<String> title;
  final Value<String?> contextWorkoutSessionId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> archivedAt;
  final Value<int> rowid;
  const AiChatSessionsCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.title = const Value.absent(),
    this.contextWorkoutSessionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiChatSessionsCompanion.insert({
    required String id,
    this.userProfileId = const Value.absent(),
    required String title,
    this.contextWorkoutSessionId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<AiChatSession> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<String>? title,
    Expression<String>? contextWorkoutSessionId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (title != null) 'title': title,
      if (contextWorkoutSessionId != null)
        'context_workout_session_id': contextWorkoutSessionId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiChatSessionsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? userProfileId,
      Value<String>? title,
      Value<String?>? contextWorkoutSessionId,
      Value<int>? createdAt,
      Value<int>? updatedAt,
      Value<int?>? archivedAt,
      Value<int>? rowid}) {
    return AiChatSessionsCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      title: title ?? this.title,
      contextWorkoutSessionId:
          contextWorkoutSessionId ?? this.contextWorkoutSessionId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (contextWorkoutSessionId.present) {
      map['context_workout_session_id'] =
          Variable<String>(contextWorkoutSessionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<int>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiChatSessionsCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('title: $title, ')
          ..write('contextWorkoutSessionId: $contextWorkoutSessionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiChatMessagesTable extends AiChatMessages
    with TableInfo<$AiChatMessagesTable, AiChatMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiChatMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
      'session_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ai_chat_sessions (id) ON DELETE CASCADE'));
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1, maxTextLength: 12000),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _metadataJsonMeta =
      const VerificationMeta('metadataJson');
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
      'metadata_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, sessionId, role, content, metadataJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_chat_messages';
  @override
  VerificationContext validateIntegrity(Insertable<AiChatMessage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
          _metadataJsonMeta,
          metadataJson.isAcceptableOrUnknown(
              data['metadata_json']!, _metadataJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiChatMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiChatMessage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_id'])!,
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      metadataJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metadata_json']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AiChatMessagesTable createAlias(String alias) {
    return $AiChatMessagesTable(attachedDatabase, alias);
  }
}

class AiChatMessage extends DataClass implements Insertable<AiChatMessage> {
  final String id;
  final String sessionId;
  final String role;
  final String content;
  final String? metadataJson;
  final int createdAt;
  const AiChatMessage(
      {required this.id,
      required this.sessionId,
      required this.role,
      required this.content,
      this.metadataJson,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['role'] = Variable<String>(role);
    map['content'] = Variable<String>(content);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  AiChatMessagesCompanion toCompanion(bool nullToAbsent) {
    return AiChatMessagesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      role: Value(role),
      content: Value(content),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
      createdAt: Value(createdAt),
    );
  }

  factory AiChatMessage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiChatMessage(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      role: serializer.fromJson<String>(json['role']),
      content: serializer.fromJson<String>(json['content']),
      metadataJson: serializer.fromJson<String?>(json['metadataJson']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'role': serializer.toJson<String>(role),
      'content': serializer.toJson<String>(content),
      'metadataJson': serializer.toJson<String?>(metadataJson),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  AiChatMessage copyWith(
          {String? id,
          String? sessionId,
          String? role,
          String? content,
          Value<String?> metadataJson = const Value.absent(),
          int? createdAt}) =>
      AiChatMessage(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        role: role ?? this.role,
        content: content ?? this.content,
        metadataJson:
            metadataJson.present ? metadataJson.value : this.metadataJson,
        createdAt: createdAt ?? this.createdAt,
      );
  AiChatMessage copyWithCompanion(AiChatMessagesCompanion data) {
    return AiChatMessage(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiChatMessage(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, role, content, metadataJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiChatMessage &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.role == this.role &&
          other.content == this.content &&
          other.metadataJson == this.metadataJson &&
          other.createdAt == this.createdAt);
}

class AiChatMessagesCompanion extends UpdateCompanion<AiChatMessage> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> role;
  final Value<String> content;
  final Value<String?> metadataJson;
  final Value<int> createdAt;
  final Value<int> rowid;
  const AiChatMessagesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.metadataJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiChatMessagesCompanion.insert({
    required String id,
    required String sessionId,
    required String role,
    required String content,
    this.metadataJson = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        sessionId = Value(sessionId),
        role = Value(role),
        content = Value(content),
        createdAt = Value(createdAt);
  static Insertable<AiChatMessage> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<String>? metadataJson,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (metadataJson != null) 'metadata_json': metadataJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiChatMessagesCompanion copyWith(
      {Value<String>? id,
      Value<String>? sessionId,
      Value<String>? role,
      Value<String>? content,
      Value<String?>? metadataJson,
      Value<int>? createdAt,
      Value<int>? rowid}) {
    return AiChatMessagesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      role: role ?? this.role,
      content: content ?? this.content,
      metadataJson: metadataJson ?? this.metadataJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiChatMessagesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('metadataJson: $metadataJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthSummarySnapshotsTable extends HealthSummarySnapshots
    with TableInfo<$HealthSummarySnapshotsTable, HealthSummarySnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthSummarySnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userProfileIdMeta =
      const VerificationMeta('userProfileId');
  @override
  late final GeneratedColumn<String> userProfileId = GeneratedColumn<String>(
      'user_profile_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_profiles (id) ON DELETE SET NULL'));
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _capturedAtMeta =
      const VerificationMeta('capturedAt');
  @override
  late final GeneratedColumn<int> capturedAt = GeneratedColumn<int>(
      'captured_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _restingHrMeta =
      const VerificationMeta('restingHr');
  @override
  late final GeneratedColumn<double> restingHr = GeneratedColumn<double>(
      'resting_hr', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _hrvMsMeta = const VerificationMeta('hrvMs');
  @override
  late final GeneratedColumn<double> hrvMs = GeneratedColumn<double>(
      'hrv_ms', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _sleepMinutesMeta =
      const VerificationMeta('sleepMinutes');
  @override
  late final GeneratedColumn<int> sleepMinutes = GeneratedColumn<int>(
      'sleep_minutes', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
      'steps', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _activeEnergyKcalMeta =
      const VerificationMeta('activeEnergyKcal');
  @override
  late final GeneratedColumn<double> activeEnergyKcal = GeneratedColumn<double>(
      'active_energy_kcal', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _readinessScoreMeta =
      const VerificationMeta('readinessScore');
  @override
  late final GeneratedColumn<double> readinessScore = GeneratedColumn<double>(
      'readiness_score', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _rawPayloadJsonMeta =
      const VerificationMeta('rawPayloadJson');
  @override
  late final GeneratedColumn<String> rawPayloadJson = GeneratedColumn<String>(
      'raw_payload_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userProfileId,
        source,
        capturedAt,
        restingHr,
        hrvMs,
        sleepMinutes,
        steps,
        activeEnergyKcal,
        readinessScore,
        rawPayloadJson,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_summary_snapshots';
  @override
  VerificationContext validateIntegrity(
      Insertable<HealthSummarySnapshot> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_profile_id')) {
      context.handle(
          _userProfileIdMeta,
          userProfileId.isAcceptableOrUnknown(
              data['user_profile_id']!, _userProfileIdMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('captured_at')) {
      context.handle(
          _capturedAtMeta,
          capturedAt.isAcceptableOrUnknown(
              data['captured_at']!, _capturedAtMeta));
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    if (data.containsKey('resting_hr')) {
      context.handle(_restingHrMeta,
          restingHr.isAcceptableOrUnknown(data['resting_hr']!, _restingHrMeta));
    }
    if (data.containsKey('hrv_ms')) {
      context.handle(
          _hrvMsMeta, hrvMs.isAcceptableOrUnknown(data['hrv_ms']!, _hrvMsMeta));
    }
    if (data.containsKey('sleep_minutes')) {
      context.handle(
          _sleepMinutesMeta,
          sleepMinutes.isAcceptableOrUnknown(
              data['sleep_minutes']!, _sleepMinutesMeta));
    }
    if (data.containsKey('steps')) {
      context.handle(
          _stepsMeta, steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta));
    }
    if (data.containsKey('active_energy_kcal')) {
      context.handle(
          _activeEnergyKcalMeta,
          activeEnergyKcal.isAcceptableOrUnknown(
              data['active_energy_kcal']!, _activeEnergyKcalMeta));
    }
    if (data.containsKey('readiness_score')) {
      context.handle(
          _readinessScoreMeta,
          readinessScore.isAcceptableOrUnknown(
              data['readiness_score']!, _readinessScoreMeta));
    }
    if (data.containsKey('raw_payload_json')) {
      context.handle(
          _rawPayloadJsonMeta,
          rawPayloadJson.isAcceptableOrUnknown(
              data['raw_payload_json']!, _rawPayloadJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthSummarySnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthSummarySnapshot(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userProfileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_profile_id']),
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      capturedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}captured_at'])!,
      restingHr: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}resting_hr']),
      hrvMs: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}hrv_ms']),
      sleepMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sleep_minutes']),
      steps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}steps']),
      activeEnergyKcal: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}active_energy_kcal']),
      readinessScore: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}readiness_score']),
      rawPayloadJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}raw_payload_json']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $HealthSummarySnapshotsTable createAlias(String alias) {
    return $HealthSummarySnapshotsTable(attachedDatabase, alias);
  }
}

class HealthSummarySnapshot extends DataClass
    implements Insertable<HealthSummarySnapshot> {
  final String id;
  final String? userProfileId;
  final String source;
  final int capturedAt;
  final double? restingHr;
  final double? hrvMs;
  final int? sleepMinutes;
  final int? steps;
  final double? activeEnergyKcal;
  final double? readinessScore;
  final String? rawPayloadJson;
  final int createdAt;
  const HealthSummarySnapshot(
      {required this.id,
      this.userProfileId,
      required this.source,
      required this.capturedAt,
      this.restingHr,
      this.hrvMs,
      this.sleepMinutes,
      this.steps,
      this.activeEnergyKcal,
      this.readinessScore,
      this.rawPayloadJson,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || userProfileId != null) {
      map['user_profile_id'] = Variable<String>(userProfileId);
    }
    map['source'] = Variable<String>(source);
    map['captured_at'] = Variable<int>(capturedAt);
    if (!nullToAbsent || restingHr != null) {
      map['resting_hr'] = Variable<double>(restingHr);
    }
    if (!nullToAbsent || hrvMs != null) {
      map['hrv_ms'] = Variable<double>(hrvMs);
    }
    if (!nullToAbsent || sleepMinutes != null) {
      map['sleep_minutes'] = Variable<int>(sleepMinutes);
    }
    if (!nullToAbsent || steps != null) {
      map['steps'] = Variable<int>(steps);
    }
    if (!nullToAbsent || activeEnergyKcal != null) {
      map['active_energy_kcal'] = Variable<double>(activeEnergyKcal);
    }
    if (!nullToAbsent || readinessScore != null) {
      map['readiness_score'] = Variable<double>(readinessScore);
    }
    if (!nullToAbsent || rawPayloadJson != null) {
      map['raw_payload_json'] = Variable<String>(rawPayloadJson);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  HealthSummarySnapshotsCompanion toCompanion(bool nullToAbsent) {
    return HealthSummarySnapshotsCompanion(
      id: Value(id),
      userProfileId: userProfileId == null && nullToAbsent
          ? const Value.absent()
          : Value(userProfileId),
      source: Value(source),
      capturedAt: Value(capturedAt),
      restingHr: restingHr == null && nullToAbsent
          ? const Value.absent()
          : Value(restingHr),
      hrvMs:
          hrvMs == null && nullToAbsent ? const Value.absent() : Value(hrvMs),
      sleepMinutes: sleepMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepMinutes),
      steps:
          steps == null && nullToAbsent ? const Value.absent() : Value(steps),
      activeEnergyKcal: activeEnergyKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(activeEnergyKcal),
      readinessScore: readinessScore == null && nullToAbsent
          ? const Value.absent()
          : Value(readinessScore),
      rawPayloadJson: rawPayloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rawPayloadJson),
      createdAt: Value(createdAt),
    );
  }

  factory HealthSummarySnapshot.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthSummarySnapshot(
      id: serializer.fromJson<String>(json['id']),
      userProfileId: serializer.fromJson<String?>(json['userProfileId']),
      source: serializer.fromJson<String>(json['source']),
      capturedAt: serializer.fromJson<int>(json['capturedAt']),
      restingHr: serializer.fromJson<double?>(json['restingHr']),
      hrvMs: serializer.fromJson<double?>(json['hrvMs']),
      sleepMinutes: serializer.fromJson<int?>(json['sleepMinutes']),
      steps: serializer.fromJson<int?>(json['steps']),
      activeEnergyKcal: serializer.fromJson<double?>(json['activeEnergyKcal']),
      readinessScore: serializer.fromJson<double?>(json['readinessScore']),
      rawPayloadJson: serializer.fromJson<String?>(json['rawPayloadJson']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userProfileId': serializer.toJson<String?>(userProfileId),
      'source': serializer.toJson<String>(source),
      'capturedAt': serializer.toJson<int>(capturedAt),
      'restingHr': serializer.toJson<double?>(restingHr),
      'hrvMs': serializer.toJson<double?>(hrvMs),
      'sleepMinutes': serializer.toJson<int?>(sleepMinutes),
      'steps': serializer.toJson<int?>(steps),
      'activeEnergyKcal': serializer.toJson<double?>(activeEnergyKcal),
      'readinessScore': serializer.toJson<double?>(readinessScore),
      'rawPayloadJson': serializer.toJson<String?>(rawPayloadJson),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  HealthSummarySnapshot copyWith(
          {String? id,
          Value<String?> userProfileId = const Value.absent(),
          String? source,
          int? capturedAt,
          Value<double?> restingHr = const Value.absent(),
          Value<double?> hrvMs = const Value.absent(),
          Value<int?> sleepMinutes = const Value.absent(),
          Value<int?> steps = const Value.absent(),
          Value<double?> activeEnergyKcal = const Value.absent(),
          Value<double?> readinessScore = const Value.absent(),
          Value<String?> rawPayloadJson = const Value.absent(),
          int? createdAt}) =>
      HealthSummarySnapshot(
        id: id ?? this.id,
        userProfileId:
            userProfileId.present ? userProfileId.value : this.userProfileId,
        source: source ?? this.source,
        capturedAt: capturedAt ?? this.capturedAt,
        restingHr: restingHr.present ? restingHr.value : this.restingHr,
        hrvMs: hrvMs.present ? hrvMs.value : this.hrvMs,
        sleepMinutes:
            sleepMinutes.present ? sleepMinutes.value : this.sleepMinutes,
        steps: steps.present ? steps.value : this.steps,
        activeEnergyKcal: activeEnergyKcal.present
            ? activeEnergyKcal.value
            : this.activeEnergyKcal,
        readinessScore:
            readinessScore.present ? readinessScore.value : this.readinessScore,
        rawPayloadJson:
            rawPayloadJson.present ? rawPayloadJson.value : this.rawPayloadJson,
        createdAt: createdAt ?? this.createdAt,
      );
  HealthSummarySnapshot copyWithCompanion(
      HealthSummarySnapshotsCompanion data) {
    return HealthSummarySnapshot(
      id: data.id.present ? data.id.value : this.id,
      userProfileId: data.userProfileId.present
          ? data.userProfileId.value
          : this.userProfileId,
      source: data.source.present ? data.source.value : this.source,
      capturedAt:
          data.capturedAt.present ? data.capturedAt.value : this.capturedAt,
      restingHr: data.restingHr.present ? data.restingHr.value : this.restingHr,
      hrvMs: data.hrvMs.present ? data.hrvMs.value : this.hrvMs,
      sleepMinutes: data.sleepMinutes.present
          ? data.sleepMinutes.value
          : this.sleepMinutes,
      steps: data.steps.present ? data.steps.value : this.steps,
      activeEnergyKcal: data.activeEnergyKcal.present
          ? data.activeEnergyKcal.value
          : this.activeEnergyKcal,
      readinessScore: data.readinessScore.present
          ? data.readinessScore.value
          : this.readinessScore,
      rawPayloadJson: data.rawPayloadJson.present
          ? data.rawPayloadJson.value
          : this.rawPayloadJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthSummarySnapshot(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('source: $source, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('restingHr: $restingHr, ')
          ..write('hrvMs: $hrvMs, ')
          ..write('sleepMinutes: $sleepMinutes, ')
          ..write('steps: $steps, ')
          ..write('activeEnergyKcal: $activeEnergyKcal, ')
          ..write('readinessScore: $readinessScore, ')
          ..write('rawPayloadJson: $rawPayloadJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userProfileId,
      source,
      capturedAt,
      restingHr,
      hrvMs,
      sleepMinutes,
      steps,
      activeEnergyKcal,
      readinessScore,
      rawPayloadJson,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthSummarySnapshot &&
          other.id == this.id &&
          other.userProfileId == this.userProfileId &&
          other.source == this.source &&
          other.capturedAt == this.capturedAt &&
          other.restingHr == this.restingHr &&
          other.hrvMs == this.hrvMs &&
          other.sleepMinutes == this.sleepMinutes &&
          other.steps == this.steps &&
          other.activeEnergyKcal == this.activeEnergyKcal &&
          other.readinessScore == this.readinessScore &&
          other.rawPayloadJson == this.rawPayloadJson &&
          other.createdAt == this.createdAt);
}

class HealthSummarySnapshotsCompanion
    extends UpdateCompanion<HealthSummarySnapshot> {
  final Value<String> id;
  final Value<String?> userProfileId;
  final Value<String> source;
  final Value<int> capturedAt;
  final Value<double?> restingHr;
  final Value<double?> hrvMs;
  final Value<int?> sleepMinutes;
  final Value<int?> steps;
  final Value<double?> activeEnergyKcal;
  final Value<double?> readinessScore;
  final Value<String?> rawPayloadJson;
  final Value<int> createdAt;
  final Value<int> rowid;
  const HealthSummarySnapshotsCompanion({
    this.id = const Value.absent(),
    this.userProfileId = const Value.absent(),
    this.source = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.restingHr = const Value.absent(),
    this.hrvMs = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.steps = const Value.absent(),
    this.activeEnergyKcal = const Value.absent(),
    this.readinessScore = const Value.absent(),
    this.rawPayloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthSummarySnapshotsCompanion.insert({
    required String id,
    this.userProfileId = const Value.absent(),
    required String source,
    required int capturedAt,
    this.restingHr = const Value.absent(),
    this.hrvMs = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.steps = const Value.absent(),
    this.activeEnergyKcal = const Value.absent(),
    this.readinessScore = const Value.absent(),
    this.rawPayloadJson = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        source = Value(source),
        capturedAt = Value(capturedAt),
        createdAt = Value(createdAt);
  static Insertable<HealthSummarySnapshot> custom({
    Expression<String>? id,
    Expression<String>? userProfileId,
    Expression<String>? source,
    Expression<int>? capturedAt,
    Expression<double>? restingHr,
    Expression<double>? hrvMs,
    Expression<int>? sleepMinutes,
    Expression<int>? steps,
    Expression<double>? activeEnergyKcal,
    Expression<double>? readinessScore,
    Expression<String>? rawPayloadJson,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userProfileId != null) 'user_profile_id': userProfileId,
      if (source != null) 'source': source,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (restingHr != null) 'resting_hr': restingHr,
      if (hrvMs != null) 'hrv_ms': hrvMs,
      if (sleepMinutes != null) 'sleep_minutes': sleepMinutes,
      if (steps != null) 'steps': steps,
      if (activeEnergyKcal != null) 'active_energy_kcal': activeEnergyKcal,
      if (readinessScore != null) 'readiness_score': readinessScore,
      if (rawPayloadJson != null) 'raw_payload_json': rawPayloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthSummarySnapshotsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? userProfileId,
      Value<String>? source,
      Value<int>? capturedAt,
      Value<double?>? restingHr,
      Value<double?>? hrvMs,
      Value<int?>? sleepMinutes,
      Value<int?>? steps,
      Value<double?>? activeEnergyKcal,
      Value<double?>? readinessScore,
      Value<String?>? rawPayloadJson,
      Value<int>? createdAt,
      Value<int>? rowid}) {
    return HealthSummarySnapshotsCompanion(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      source: source ?? this.source,
      capturedAt: capturedAt ?? this.capturedAt,
      restingHr: restingHr ?? this.restingHr,
      hrvMs: hrvMs ?? this.hrvMs,
      sleepMinutes: sleepMinutes ?? this.sleepMinutes,
      steps: steps ?? this.steps,
      activeEnergyKcal: activeEnergyKcal ?? this.activeEnergyKcal,
      readinessScore: readinessScore ?? this.readinessScore,
      rawPayloadJson: rawPayloadJson ?? this.rawPayloadJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userProfileId.present) {
      map['user_profile_id'] = Variable<String>(userProfileId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<int>(capturedAt.value);
    }
    if (restingHr.present) {
      map['resting_hr'] = Variable<double>(restingHr.value);
    }
    if (hrvMs.present) {
      map['hrv_ms'] = Variable<double>(hrvMs.value);
    }
    if (sleepMinutes.present) {
      map['sleep_minutes'] = Variable<int>(sleepMinutes.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (activeEnergyKcal.present) {
      map['active_energy_kcal'] = Variable<double>(activeEnergyKcal.value);
    }
    if (readinessScore.present) {
      map['readiness_score'] = Variable<double>(readinessScore.value);
    }
    if (rawPayloadJson.present) {
      map['raw_payload_json'] = Variable<String>(rawPayloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthSummarySnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('userProfileId: $userProfileId, ')
          ..write('source: $source, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('restingHr: $restingHr, ')
          ..write('hrvMs: $hrvMs, ')
          ..write('sleepMinutes: $sleepMinutes, ')
          ..write('steps: $steps, ')
          ..write('activeEnergyKcal: $activeEnergyKcal, ')
          ..write('readinessScore: $readinessScore, ')
          ..write('rawPayloadJson: $rawPayloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $UserGoalPreferencesTable userGoalPreferences =
      $UserGoalPreferencesTable(this);
  late final $InjuriesRestrictionsTable injuriesRestrictions =
      $InjuriesRestrictionsTable(this);
  late final $ApiKeyStatusMetadataTable apiKeyStatusMetadata =
      $ApiKeyStatusMetadataTable(this);
  late final $ExerciseCatalogEntriesTable exerciseCatalogEntries =
      $ExerciseCatalogEntriesTable(this);
  late final $WorkoutSessionsTable workoutSessions =
      $WorkoutSessionsTable(this);
  late final $WorkoutExercisesTable workoutExercises =
      $WorkoutExercisesTable(this);
  late final $WorkoutSetsTable workoutSets = $WorkoutSetsTable(this);
  late final $RecommendationHistoryEntriesTable recommendationHistoryEntries =
      $RecommendationHistoryEntriesTable(this);
  late final $AiChatSessionsTable aiChatSessions = $AiChatSessionsTable(this);
  late final $AiChatMessagesTable aiChatMessages = $AiChatMessagesTable(this);
  late final $HealthSummarySnapshotsTable healthSummarySnapshots =
      $HealthSummarySnapshotsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        userProfiles,
        userGoalPreferences,
        injuriesRestrictions,
        apiKeyStatusMetadata,
        exerciseCatalogEntries,
        workoutSessions,
        workoutExercises,
        workoutSets,
        recommendationHistoryEntries,
        aiChatSessions,
        aiChatMessages,
        healthSummarySnapshots
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('user_goal_preferences', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('injuries_restrictions', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_sessions', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workout_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_exercises', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('exercise_catalog_entries',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_exercises', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workout_exercises',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_sets', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('recommendation_history_entries',
                  kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workout_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('recommendation_history_entries',
                  kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('ai_chat_sessions', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workout_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('ai_chat_sessions', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('ai_chat_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('ai_chat_messages', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('health_summary_snapshots', kind: UpdateKind.update),
            ],
          ),
        ],
      );
}

typedef $$UserProfilesTableCreateCompanionBuilder = UserProfilesCompanion
    Function({
  required String id,
  required String displayName,
  Value<int?> age,
  Value<double?> heightCm,
  Value<double?> weightKg,
  Value<String?> biologicalSex,
  Value<String?> trainingExperience,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$UserProfilesTableUpdateCompanionBuilder = UserProfilesCompanion
    Function({
  Value<String> id,
  Value<String> displayName,
  Value<int?> age,
  Value<double?> heightCm,
  Value<double?> weightKg,
  Value<String?> biologicalSex,
  Value<String?> trainingExperience,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$UserProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile> {
  $$UserProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$UserGoalPreferencesTable,
      List<UserGoalPreference>> _userGoalPreferencesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.userGoalPreferences,
          aliasName: $_aliasNameGenerator(
              db.userProfiles.id, db.userGoalPreferences.userProfileId));

  $$UserGoalPreferencesTableProcessedTableManager get userGoalPreferencesRefs {
    final manager = $$UserGoalPreferencesTableTableManager(
            $_db, $_db.userGoalPreferences)
        .filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_userGoalPreferencesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InjuriesRestrictionsTable,
      List<InjuriesRestriction>> _injuriesRestrictionsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.injuriesRestrictions,
          aliasName: $_aliasNameGenerator(
              db.userProfiles.id, db.injuriesRestrictions.userProfileId));

  $$InjuriesRestrictionsTableProcessedTableManager
      get injuriesRestrictionsRefs {
    final manager = $$InjuriesRestrictionsTableTableManager(
            $_db, $_db.injuriesRestrictions)
        .filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_injuriesRestrictionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$WorkoutSessionsTable, List<WorkoutSession>>
      _workoutSessionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workoutSessions,
              aliasName: $_aliasNameGenerator(
                  db.userProfiles.id, db.workoutSessions.userProfileId));

  $$WorkoutSessionsTableProcessedTableManager get workoutSessionsRefs {
    final manager =
        $$WorkoutSessionsTableTableManager($_db, $_db.workoutSessions).filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_workoutSessionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RecommendationHistoryEntriesTable,
      List<RecommendationHistoryEntry>> _recommendationHistoryEntriesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.recommendationHistoryEntries,
          aliasName: $_aliasNameGenerator(db.userProfiles.id,
              db.recommendationHistoryEntries.userProfileId));

  $$RecommendationHistoryEntriesTableProcessedTableManager
      get recommendationHistoryEntriesRefs {
    final manager = $$RecommendationHistoryEntriesTableTableManager(
            $_db, $_db.recommendationHistoryEntries)
        .filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_recommendationHistoryEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AiChatSessionsTable, List<AiChatSession>>
      _aiChatSessionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.aiChatSessions,
              aliasName: $_aliasNameGenerator(
                  db.userProfiles.id, db.aiChatSessions.userProfileId));

  $$AiChatSessionsTableProcessedTableManager get aiChatSessionsRefs {
    final manager = $$AiChatSessionsTableTableManager($_db, $_db.aiChatSessions)
        .filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_aiChatSessionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$HealthSummarySnapshotsTable,
      List<HealthSummarySnapshot>> _healthSummarySnapshotsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.healthSummarySnapshots,
          aliasName: $_aliasNameGenerator(
              db.userProfiles.id, db.healthSummarySnapshots.userProfileId));

  $$HealthSummarySnapshotsTableProcessedTableManager
      get healthSummarySnapshotsRefs {
    final manager = $$HealthSummarySnapshotsTableTableManager(
            $_db, $_db.healthSummarySnapshots)
        .filter(
            (f) => f.userProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_healthSummarySnapshotsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get heightCm => $composableBuilder(
      column: $table.heightCm, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get trainingExperience => $composableBuilder(
      column: $table.trainingExperience,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> userGoalPreferencesRefs(
      Expression<bool> Function($$UserGoalPreferencesTableFilterComposer f) f) {
    final $$UserGoalPreferencesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userGoalPreferences,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserGoalPreferencesTableFilterComposer(
              $db: $db,
              $table: $db.userGoalPreferences,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> injuriesRestrictionsRefs(
      Expression<bool> Function($$InjuriesRestrictionsTableFilterComposer f)
          f) {
    final $$InjuriesRestrictionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.injuriesRestrictions,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InjuriesRestrictionsTableFilterComposer(
              $db: $db,
              $table: $db.injuriesRestrictions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> workoutSessionsRefs(
      Expression<bool> Function($$WorkoutSessionsTableFilterComposer f) f) {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> recommendationHistoryEntriesRefs(
      Expression<bool> Function(
              $$RecommendationHistoryEntriesTableFilterComposer f)
          f) {
    final $$RecommendationHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.recommendationHistoryEntries,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$RecommendationHistoryEntriesTableFilterComposer(
                  $db: $db,
                  $table: $db.recommendationHistoryEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> aiChatSessionsRefs(
      Expression<bool> Function($$AiChatSessionsTableFilterComposer f) f) {
    final $$AiChatSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableFilterComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> healthSummarySnapshotsRefs(
      Expression<bool> Function($$HealthSummarySnapshotsTableFilterComposer f)
          f) {
    final $$HealthSummarySnapshotsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.healthSummarySnapshots,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$HealthSummarySnapshotsTableFilterComposer(
                  $db: $db,
                  $table: $db.healthSummarySnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get heightCm => $composableBuilder(
      column: $table.heightCm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get trainingExperience => $composableBuilder(
      column: $table.trainingExperience,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex, builder: (column) => column);

  GeneratedColumn<String> get trainingExperience => $composableBuilder(
      column: $table.trainingExperience, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> userGoalPreferencesRefs<T extends Object>(
      Expression<T> Function($$UserGoalPreferencesTableAnnotationComposer a)
          f) {
    final $$UserGoalPreferencesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.userGoalPreferences,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$UserGoalPreferencesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.userGoalPreferences,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> injuriesRestrictionsRefs<T extends Object>(
      Expression<T> Function($$InjuriesRestrictionsTableAnnotationComposer a)
          f) {
    final $$InjuriesRestrictionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.injuriesRestrictions,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$InjuriesRestrictionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.injuriesRestrictions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> workoutSessionsRefs<T extends Object>(
      Expression<T> Function($$WorkoutSessionsTableAnnotationComposer a) f) {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> recommendationHistoryEntriesRefs<T extends Object>(
      Expression<T> Function(
              $$RecommendationHistoryEntriesTableAnnotationComposer a)
          f) {
    final $$RecommendationHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.recommendationHistoryEntries,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$RecommendationHistoryEntriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.recommendationHistoryEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> aiChatSessionsRefs<T extends Object>(
      Expression<T> Function($$AiChatSessionsTableAnnotationComposer a) f) {
    final $$AiChatSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.userProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> healthSummarySnapshotsRefs<T extends Object>(
      Expression<T> Function($$HealthSummarySnapshotsTableAnnotationComposer a)
          f) {
    final $$HealthSummarySnapshotsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.healthSummarySnapshots,
            getReferencedColumn: (t) => t.userProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$HealthSummarySnapshotsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.healthSummarySnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$UserProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProfilesTable,
    UserProfile,
    $$UserProfilesTableFilterComposer,
    $$UserProfilesTableOrderingComposer,
    $$UserProfilesTableAnnotationComposer,
    $$UserProfilesTableCreateCompanionBuilder,
    $$UserProfilesTableUpdateCompanionBuilder,
    (UserProfile, $$UserProfilesTableReferences),
    UserProfile,
    PrefetchHooks Function(
        {bool userGoalPreferencesRefs,
        bool injuriesRestrictionsRefs,
        bool workoutSessionsRefs,
        bool recommendationHistoryEntriesRefs,
        bool aiChatSessionsRefs,
        bool healthSummarySnapshotsRefs})> {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<int?> age = const Value.absent(),
            Value<double?> heightCm = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<String?> biologicalSex = const Value.absent(),
            Value<String?> trainingExperience = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProfilesCompanion(
            id: id,
            displayName: displayName,
            age: age,
            heightCm: heightCm,
            weightKg: weightKg,
            biologicalSex: biologicalSex,
            trainingExperience: trainingExperience,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String displayName,
            Value<int?> age = const Value.absent(),
            Value<double?> heightCm = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<String?> biologicalSex = const Value.absent(),
            Value<String?> trainingExperience = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProfilesCompanion.insert(
            id: id,
            displayName: displayName,
            age: age,
            heightCm: heightCm,
            weightKg: weightKg,
            biologicalSex: biologicalSex,
            trainingExperience: trainingExperience,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {userGoalPreferencesRefs = false,
              injuriesRestrictionsRefs = false,
              workoutSessionsRefs = false,
              recommendationHistoryEntriesRefs = false,
              aiChatSessionsRefs = false,
              healthSummarySnapshotsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userGoalPreferencesRefs) db.userGoalPreferences,
                if (injuriesRestrictionsRefs) db.injuriesRestrictions,
                if (workoutSessionsRefs) db.workoutSessions,
                if (recommendationHistoryEntriesRefs)
                  db.recommendationHistoryEntries,
                if (aiChatSessionsRefs) db.aiChatSessions,
                if (healthSummarySnapshotsRefs) db.healthSummarySnapshots
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userGoalPreferencesRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            UserGoalPreference>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._userGoalPreferencesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .userGoalPreferencesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items),
                  if (injuriesRestrictionsRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            InjuriesRestriction>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._injuriesRestrictionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .injuriesRestrictionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items),
                  if (workoutSessionsRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            WorkoutSession>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._workoutSessionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .workoutSessionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items),
                  if (recommendationHistoryEntriesRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            RecommendationHistoryEntry>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._recommendationHistoryEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .recommendationHistoryEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items),
                  if (aiChatSessionsRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            AiChatSession>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._aiChatSessionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .aiChatSessionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items),
                  if (healthSummarySnapshotsRefs)
                    await $_getPrefetchedData<UserProfile, $UserProfilesTable,
                            HealthSummarySnapshot>(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._healthSummarySnapshotsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .healthSummarySnapshotsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.userProfileId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UserProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProfilesTable,
    UserProfile,
    $$UserProfilesTableFilterComposer,
    $$UserProfilesTableOrderingComposer,
    $$UserProfilesTableAnnotationComposer,
    $$UserProfilesTableCreateCompanionBuilder,
    $$UserProfilesTableUpdateCompanionBuilder,
    (UserProfile, $$UserProfilesTableReferences),
    UserProfile,
    PrefetchHooks Function(
        {bool userGoalPreferencesRefs,
        bool injuriesRestrictionsRefs,
        bool workoutSessionsRefs,
        bool recommendationHistoryEntriesRefs,
        bool aiChatSessionsRefs,
        bool healthSummarySnapshotsRefs})>;
typedef $$UserGoalPreferencesTableCreateCompanionBuilder
    = UserGoalPreferencesCompanion Function({
  required String id,
  required String userProfileId,
  required String primaryGoal,
  required int targetWorkoutsPerWeek,
  required int preferredSessionMinutes,
  Value<String?> preferredSplit,
  Value<String?> aiSetupPrompt,
  required String equipmentAccessJson,
  Value<String?> notes,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$UserGoalPreferencesTableUpdateCompanionBuilder
    = UserGoalPreferencesCompanion Function({
  Value<String> id,
  Value<String> userProfileId,
  Value<String> primaryGoal,
  Value<int> targetWorkoutsPerWeek,
  Value<int> preferredSessionMinutes,
  Value<String?> preferredSplit,
  Value<String?> aiSetupPrompt,
  Value<String> equipmentAccessJson,
  Value<String?> notes,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$UserGoalPreferencesTableReferences extends BaseReferences<
    _$AppDatabase, $UserGoalPreferencesTable, UserGoalPreference> {
  $$UserGoalPreferencesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.userGoalPreferences.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id')!;

    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$UserGoalPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $UserGoalPreferencesTable> {
  $$UserGoalPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get primaryGoal => $composableBuilder(
      column: $table.primaryGoal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetWorkoutsPerWeek => $composableBuilder(
      column: $table.targetWorkoutsPerWeek,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get preferredSessionMinutes => $composableBuilder(
      column: $table.preferredSessionMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get preferredSplit => $composableBuilder(
      column: $table.preferredSplit,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get aiSetupPrompt => $composableBuilder(
      column: $table.aiSetupPrompt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get equipmentAccessJson => $composableBuilder(
      column: $table.equipmentAccessJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserGoalPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserGoalPreferencesTable> {
  $$UserGoalPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get primaryGoal => $composableBuilder(
      column: $table.primaryGoal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetWorkoutsPerWeek => $composableBuilder(
      column: $table.targetWorkoutsPerWeek,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get preferredSessionMinutes => $composableBuilder(
      column: $table.preferredSessionMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get preferredSplit => $composableBuilder(
      column: $table.preferredSplit,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get aiSetupPrompt => $composableBuilder(
      column: $table.aiSetupPrompt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get equipmentAccessJson => $composableBuilder(
      column: $table.equipmentAccessJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserGoalPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserGoalPreferencesTable> {
  $$UserGoalPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get primaryGoal => $composableBuilder(
      column: $table.primaryGoal, builder: (column) => column);

  GeneratedColumn<int> get targetWorkoutsPerWeek => $composableBuilder(
      column: $table.targetWorkoutsPerWeek, builder: (column) => column);

  GeneratedColumn<int> get preferredSessionMinutes => $composableBuilder(
      column: $table.preferredSessionMinutes, builder: (column) => column);

  GeneratedColumn<String> get preferredSplit => $composableBuilder(
      column: $table.preferredSplit, builder: (column) => column);

  GeneratedColumn<String> get aiSetupPrompt => $composableBuilder(
      column: $table.aiSetupPrompt, builder: (column) => column);

  GeneratedColumn<String> get equipmentAccessJson => $composableBuilder(
      column: $table.equipmentAccessJson, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserGoalPreferencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserGoalPreferencesTable,
    UserGoalPreference,
    $$UserGoalPreferencesTableFilterComposer,
    $$UserGoalPreferencesTableOrderingComposer,
    $$UserGoalPreferencesTableAnnotationComposer,
    $$UserGoalPreferencesTableCreateCompanionBuilder,
    $$UserGoalPreferencesTableUpdateCompanionBuilder,
    (UserGoalPreference, $$UserGoalPreferencesTableReferences),
    UserGoalPreference,
    PrefetchHooks Function({bool userProfileId})> {
  $$UserGoalPreferencesTableTableManager(
      _$AppDatabase db, $UserGoalPreferencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserGoalPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserGoalPreferencesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserGoalPreferencesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userProfileId = const Value.absent(),
            Value<String> primaryGoal = const Value.absent(),
            Value<int> targetWorkoutsPerWeek = const Value.absent(),
            Value<int> preferredSessionMinutes = const Value.absent(),
            Value<String?> preferredSplit = const Value.absent(),
            Value<String?> aiSetupPrompt = const Value.absent(),
            Value<String> equipmentAccessJson = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserGoalPreferencesCompanion(
            id: id,
            userProfileId: userProfileId,
            primaryGoal: primaryGoal,
            targetWorkoutsPerWeek: targetWorkoutsPerWeek,
            preferredSessionMinutes: preferredSessionMinutes,
            preferredSplit: preferredSplit,
            aiSetupPrompt: aiSetupPrompt,
            equipmentAccessJson: equipmentAccessJson,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userProfileId,
            required String primaryGoal,
            required int targetWorkoutsPerWeek,
            required int preferredSessionMinutes,
            Value<String?> preferredSplit = const Value.absent(),
            Value<String?> aiSetupPrompt = const Value.absent(),
            required String equipmentAccessJson,
            Value<String?> notes = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              UserGoalPreferencesCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            primaryGoal: primaryGoal,
            targetWorkoutsPerWeek: targetWorkoutsPerWeek,
            preferredSessionMinutes: preferredSessionMinutes,
            preferredSplit: preferredSplit,
            aiSetupPrompt: aiSetupPrompt,
            equipmentAccessJson: equipmentAccessJson,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserGoalPreferencesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userProfileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable: $$UserGoalPreferencesTableReferences
                        ._userProfileIdTable(db),
                    referencedColumn: $$UserGoalPreferencesTableReferences
                        ._userProfileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$UserGoalPreferencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserGoalPreferencesTable,
    UserGoalPreference,
    $$UserGoalPreferencesTableFilterComposer,
    $$UserGoalPreferencesTableOrderingComposer,
    $$UserGoalPreferencesTableAnnotationComposer,
    $$UserGoalPreferencesTableCreateCompanionBuilder,
    $$UserGoalPreferencesTableUpdateCompanionBuilder,
    (UserGoalPreference, $$UserGoalPreferencesTableReferences),
    UserGoalPreference,
    PrefetchHooks Function({bool userProfileId})>;
typedef $$InjuriesRestrictionsTableCreateCompanionBuilder
    = InjuriesRestrictionsCompanion Function({
  required String id,
  required String userProfileId,
  required String bodyRegion,
  required String restrictionType,
  required String severity,
  Value<String?> notes,
  Value<bool> isActive,
  Value<int?> startedAt,
  Value<int?> endedAt,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$InjuriesRestrictionsTableUpdateCompanionBuilder
    = InjuriesRestrictionsCompanion Function({
  Value<String> id,
  Value<String> userProfileId,
  Value<String> bodyRegion,
  Value<String> restrictionType,
  Value<String> severity,
  Value<String?> notes,
  Value<bool> isActive,
  Value<int?> startedAt,
  Value<int?> endedAt,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$InjuriesRestrictionsTableReferences extends BaseReferences<
    _$AppDatabase, $InjuriesRestrictionsTable, InjuriesRestriction> {
  $$InjuriesRestrictionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.injuriesRestrictions.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id')!;

    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InjuriesRestrictionsTableFilterComposer
    extends Composer<_$AppDatabase, $InjuriesRestrictionsTable> {
  $$InjuriesRestrictionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyRegion => $composableBuilder(
      column: $table.bodyRegion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get restrictionType => $composableBuilder(
      column: $table.restrictionType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get severity => $composableBuilder(
      column: $table.severity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InjuriesRestrictionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InjuriesRestrictionsTable> {
  $$InjuriesRestrictionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyRegion => $composableBuilder(
      column: $table.bodyRegion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get restrictionType => $composableBuilder(
      column: $table.restrictionType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get severity => $composableBuilder(
      column: $table.severity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InjuriesRestrictionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InjuriesRestrictionsTable> {
  $$InjuriesRestrictionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bodyRegion => $composableBuilder(
      column: $table.bodyRegion, builder: (column) => column);

  GeneratedColumn<String> get restrictionType => $composableBuilder(
      column: $table.restrictionType, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InjuriesRestrictionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InjuriesRestrictionsTable,
    InjuriesRestriction,
    $$InjuriesRestrictionsTableFilterComposer,
    $$InjuriesRestrictionsTableOrderingComposer,
    $$InjuriesRestrictionsTableAnnotationComposer,
    $$InjuriesRestrictionsTableCreateCompanionBuilder,
    $$InjuriesRestrictionsTableUpdateCompanionBuilder,
    (InjuriesRestriction, $$InjuriesRestrictionsTableReferences),
    InjuriesRestriction,
    PrefetchHooks Function({bool userProfileId})> {
  $$InjuriesRestrictionsTableTableManager(
      _$AppDatabase db, $InjuriesRestrictionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InjuriesRestrictionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InjuriesRestrictionsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InjuriesRestrictionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userProfileId = const Value.absent(),
            Value<String> bodyRegion = const Value.absent(),
            Value<String> restrictionType = const Value.absent(),
            Value<String> severity = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int?> startedAt = const Value.absent(),
            Value<int?> endedAt = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InjuriesRestrictionsCompanion(
            id: id,
            userProfileId: userProfileId,
            bodyRegion: bodyRegion,
            restrictionType: restrictionType,
            severity: severity,
            notes: notes,
            isActive: isActive,
            startedAt: startedAt,
            endedAt: endedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userProfileId,
            required String bodyRegion,
            required String restrictionType,
            required String severity,
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int?> startedAt = const Value.absent(),
            Value<int?> endedAt = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              InjuriesRestrictionsCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            bodyRegion: bodyRegion,
            restrictionType: restrictionType,
            severity: severity,
            notes: notes,
            isActive: isActive,
            startedAt: startedAt,
            endedAt: endedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InjuriesRestrictionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userProfileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable: $$InjuriesRestrictionsTableReferences
                        ._userProfileIdTable(db),
                    referencedColumn: $$InjuriesRestrictionsTableReferences
                        ._userProfileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InjuriesRestrictionsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $InjuriesRestrictionsTable,
        InjuriesRestriction,
        $$InjuriesRestrictionsTableFilterComposer,
        $$InjuriesRestrictionsTableOrderingComposer,
        $$InjuriesRestrictionsTableAnnotationComposer,
        $$InjuriesRestrictionsTableCreateCompanionBuilder,
        $$InjuriesRestrictionsTableUpdateCompanionBuilder,
        (InjuriesRestriction, $$InjuriesRestrictionsTableReferences),
        InjuriesRestriction,
        PrefetchHooks Function({bool userProfileId})>;
typedef $$ApiKeyStatusMetadataTableCreateCompanionBuilder
    = ApiKeyStatusMetadataCompanion Function({
  required String id,
  required String provider,
  Value<bool> isConfigured,
  Value<int?> lastValidatedAt,
  Value<int?> lastErrorAt,
  Value<String?> lastErrorMessage,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$ApiKeyStatusMetadataTableUpdateCompanionBuilder
    = ApiKeyStatusMetadataCompanion Function({
  Value<String> id,
  Value<String> provider,
  Value<bool> isConfigured,
  Value<int?> lastValidatedAt,
  Value<int?> lastErrorAt,
  Value<String?> lastErrorMessage,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

class $$ApiKeyStatusMetadataTableFilterComposer
    extends Composer<_$AppDatabase, $ApiKeyStatusMetadataTable> {
  $$ApiKeyStatusMetadataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get provider => $composableBuilder(
      column: $table.provider, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isConfigured => $composableBuilder(
      column: $table.isConfigured, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastValidatedAt => $composableBuilder(
      column: $table.lastValidatedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastErrorAt => $composableBuilder(
      column: $table.lastErrorAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastErrorMessage => $composableBuilder(
      column: $table.lastErrorMessage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$ApiKeyStatusMetadataTableOrderingComposer
    extends Composer<_$AppDatabase, $ApiKeyStatusMetadataTable> {
  $$ApiKeyStatusMetadataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get provider => $composableBuilder(
      column: $table.provider, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isConfigured => $composableBuilder(
      column: $table.isConfigured,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastValidatedAt => $composableBuilder(
      column: $table.lastValidatedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastErrorAt => $composableBuilder(
      column: $table.lastErrorAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastErrorMessage => $composableBuilder(
      column: $table.lastErrorMessage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ApiKeyStatusMetadataTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApiKeyStatusMetadataTable> {
  $$ApiKeyStatusMetadataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<bool> get isConfigured => $composableBuilder(
      column: $table.isConfigured, builder: (column) => column);

  GeneratedColumn<int> get lastValidatedAt => $composableBuilder(
      column: $table.lastValidatedAt, builder: (column) => column);

  GeneratedColumn<int> get lastErrorAt => $composableBuilder(
      column: $table.lastErrorAt, builder: (column) => column);

  GeneratedColumn<String> get lastErrorMessage => $composableBuilder(
      column: $table.lastErrorMessage, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ApiKeyStatusMetadataTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ApiKeyStatusMetadataTable,
    ApiKeyStatusMetadataData,
    $$ApiKeyStatusMetadataTableFilterComposer,
    $$ApiKeyStatusMetadataTableOrderingComposer,
    $$ApiKeyStatusMetadataTableAnnotationComposer,
    $$ApiKeyStatusMetadataTableCreateCompanionBuilder,
    $$ApiKeyStatusMetadataTableUpdateCompanionBuilder,
    (
      ApiKeyStatusMetadataData,
      BaseReferences<_$AppDatabase, $ApiKeyStatusMetadataTable,
          ApiKeyStatusMetadataData>
    ),
    ApiKeyStatusMetadataData,
    PrefetchHooks Function()> {
  $$ApiKeyStatusMetadataTableTableManager(
      _$AppDatabase db, $ApiKeyStatusMetadataTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiKeyStatusMetadataTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiKeyStatusMetadataTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiKeyStatusMetadataTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> provider = const Value.absent(),
            Value<bool> isConfigured = const Value.absent(),
            Value<int?> lastValidatedAt = const Value.absent(),
            Value<int?> lastErrorAt = const Value.absent(),
            Value<String?> lastErrorMessage = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiKeyStatusMetadataCompanion(
            id: id,
            provider: provider,
            isConfigured: isConfigured,
            lastValidatedAt: lastValidatedAt,
            lastErrorAt: lastErrorAt,
            lastErrorMessage: lastErrorMessage,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String provider,
            Value<bool> isConfigured = const Value.absent(),
            Value<int?> lastValidatedAt = const Value.absent(),
            Value<int?> lastErrorAt = const Value.absent(),
            Value<String?> lastErrorMessage = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiKeyStatusMetadataCompanion.insert(
            id: id,
            provider: provider,
            isConfigured: isConfigured,
            lastValidatedAt: lastValidatedAt,
            lastErrorAt: lastErrorAt,
            lastErrorMessage: lastErrorMessage,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ApiKeyStatusMetadataTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ApiKeyStatusMetadataTable,
        ApiKeyStatusMetadataData,
        $$ApiKeyStatusMetadataTableFilterComposer,
        $$ApiKeyStatusMetadataTableOrderingComposer,
        $$ApiKeyStatusMetadataTableAnnotationComposer,
        $$ApiKeyStatusMetadataTableCreateCompanionBuilder,
        $$ApiKeyStatusMetadataTableUpdateCompanionBuilder,
        (
          ApiKeyStatusMetadataData,
          BaseReferences<_$AppDatabase, $ApiKeyStatusMetadataTable,
              ApiKeyStatusMetadataData>
        ),
        ApiKeyStatusMetadataData,
        PrefetchHooks Function()>;
typedef $$ExerciseCatalogEntriesTableCreateCompanionBuilder
    = ExerciseCatalogEntriesCompanion Function({
  required String id,
  required String slug,
  required String name,
  required String primaryMuscle,
  required String secondaryMusclesJson,
  required String equipment,
  required String movementPattern,
  required String instructions,
  Value<bool> isCustom,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$ExerciseCatalogEntriesTableUpdateCompanionBuilder
    = ExerciseCatalogEntriesCompanion Function({
  Value<String> id,
  Value<String> slug,
  Value<String> name,
  Value<String> primaryMuscle,
  Value<String> secondaryMusclesJson,
  Value<String> equipment,
  Value<String> movementPattern,
  Value<String> instructions,
  Value<bool> isCustom,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$ExerciseCatalogEntriesTableReferences extends BaseReferences<
    _$AppDatabase, $ExerciseCatalogEntriesTable, ExerciseCatalogEntry> {
  $$ExerciseCatalogEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExercise>>
      _workoutExercisesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workoutExercises,
              aliasName: $_aliasNameGenerator(db.exerciseCatalogEntries.id,
                  db.workoutExercises.exerciseId));

  $$WorkoutExercisesTableProcessedTableManager get workoutExercisesRefs {
    final manager = $$WorkoutExercisesTableTableManager(
            $_db, $_db.workoutExercises)
        .filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_workoutExercisesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ExerciseCatalogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseCatalogEntriesTable> {
  $$ExerciseCatalogEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get primaryMuscle => $composableBuilder(
      column: $table.primaryMuscle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get secondaryMusclesJson => $composableBuilder(
      column: $table.secondaryMusclesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get equipment => $composableBuilder(
      column: $table.equipment, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get movementPattern => $composableBuilder(
      column: $table.movementPattern,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> workoutExercisesRefs(
      Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableFilterComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExerciseCatalogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseCatalogEntriesTable> {
  $$ExerciseCatalogEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get primaryMuscle => $composableBuilder(
      column: $table.primaryMuscle,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get secondaryMusclesJson => $composableBuilder(
      column: $table.secondaryMusclesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get equipment => $composableBuilder(
      column: $table.equipment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get movementPattern => $composableBuilder(
      column: $table.movementPattern,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ExerciseCatalogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseCatalogEntriesTable> {
  $$ExerciseCatalogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get primaryMuscle => $composableBuilder(
      column: $table.primaryMuscle, builder: (column) => column);

  GeneratedColumn<String> get secondaryMusclesJson => $composableBuilder(
      column: $table.secondaryMusclesJson, builder: (column) => column);

  GeneratedColumn<String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumn<String> get movementPattern => $composableBuilder(
      column: $table.movementPattern, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> workoutExercisesRefs<T extends Object>(
      Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExerciseCatalogEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExerciseCatalogEntriesTable,
    ExerciseCatalogEntry,
    $$ExerciseCatalogEntriesTableFilterComposer,
    $$ExerciseCatalogEntriesTableOrderingComposer,
    $$ExerciseCatalogEntriesTableAnnotationComposer,
    $$ExerciseCatalogEntriesTableCreateCompanionBuilder,
    $$ExerciseCatalogEntriesTableUpdateCompanionBuilder,
    (ExerciseCatalogEntry, $$ExerciseCatalogEntriesTableReferences),
    ExerciseCatalogEntry,
    PrefetchHooks Function({bool workoutExercisesRefs})> {
  $$ExerciseCatalogEntriesTableTableManager(
      _$AppDatabase db, $ExerciseCatalogEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseCatalogEntriesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseCatalogEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseCatalogEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> slug = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> primaryMuscle = const Value.absent(),
            Value<String> secondaryMusclesJson = const Value.absent(),
            Value<String> equipment = const Value.absent(),
            Value<String> movementPattern = const Value.absent(),
            Value<String> instructions = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseCatalogEntriesCompanion(
            id: id,
            slug: slug,
            name: name,
            primaryMuscle: primaryMuscle,
            secondaryMusclesJson: secondaryMusclesJson,
            equipment: equipment,
            movementPattern: movementPattern,
            instructions: instructions,
            isCustom: isCustom,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String slug,
            required String name,
            required String primaryMuscle,
            required String secondaryMusclesJson,
            required String equipment,
            required String movementPattern,
            required String instructions,
            Value<bool> isCustom = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExerciseCatalogEntriesCompanion.insert(
            id: id,
            slug: slug,
            name: name,
            primaryMuscle: primaryMuscle,
            secondaryMusclesJson: secondaryMusclesJson,
            equipment: equipment,
            movementPattern: movementPattern,
            instructions: instructions,
            isCustom: isCustom,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExerciseCatalogEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workoutExercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workoutExercisesRefs) db.workoutExercises
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutExercisesRefs)
                    await $_getPrefetchedData<ExerciseCatalogEntry,
                            $ExerciseCatalogEntriesTable, WorkoutExercise>(
                        currentTable: table,
                        referencedTable: $$ExerciseCatalogEntriesTableReferences
                            ._workoutExercisesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExerciseCatalogEntriesTableReferences(
                                    db, table, p0)
                                .workoutExercisesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.exerciseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ExerciseCatalogEntriesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ExerciseCatalogEntriesTable,
        ExerciseCatalogEntry,
        $$ExerciseCatalogEntriesTableFilterComposer,
        $$ExerciseCatalogEntriesTableOrderingComposer,
        $$ExerciseCatalogEntriesTableAnnotationComposer,
        $$ExerciseCatalogEntriesTableCreateCompanionBuilder,
        $$ExerciseCatalogEntriesTableUpdateCompanionBuilder,
        (ExerciseCatalogEntry, $$ExerciseCatalogEntriesTableReferences),
        ExerciseCatalogEntry,
        PrefetchHooks Function({bool workoutExercisesRefs})>;
typedef $$WorkoutSessionsTableCreateCompanionBuilder = WorkoutSessionsCompanion
    Function({
  required String id,
  Value<String?> userProfileId,
  required int startedAt,
  Value<int?> endedAt,
  required String sessionType,
  Value<String?> notes,
  Value<int?> perceivedExertion,
  required String source,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$WorkoutSessionsTableUpdateCompanionBuilder = WorkoutSessionsCompanion
    Function({
  Value<String> id,
  Value<String?> userProfileId,
  Value<int> startedAt,
  Value<int?> endedAt,
  Value<String> sessionType,
  Value<String?> notes,
  Value<int?> perceivedExertion,
  Value<String> source,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$WorkoutSessionsTableReferences extends BaseReferences<
    _$AppDatabase, $WorkoutSessionsTable, WorkoutSession> {
  $$WorkoutSessionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.workoutSessions.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager? get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id');
    if ($_column == null) return null;
    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExercise>>
      _workoutExercisesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workoutExercises,
              aliasName: $_aliasNameGenerator(
                  db.workoutSessions.id, db.workoutExercises.workoutSessionId));

  $$WorkoutExercisesTableProcessedTableManager get workoutExercisesRefs {
    final manager =
        $$WorkoutExercisesTableTableManager($_db, $_db.workoutExercises).filter(
            (f) =>
                f.workoutSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_workoutExercisesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RecommendationHistoryEntriesTable,
      List<RecommendationHistoryEntry>> _recommendationHistoryEntriesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.recommendationHistoryEntries,
          aliasName: $_aliasNameGenerator(db.workoutSessions.id,
              db.recommendationHistoryEntries.workoutSessionId));

  $$RecommendationHistoryEntriesTableProcessedTableManager
      get recommendationHistoryEntriesRefs {
    final manager = $$RecommendationHistoryEntriesTableTableManager(
            $_db, $_db.recommendationHistoryEntries)
        .filter((f) =>
            f.workoutSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult
        .readTableOrNull(_recommendationHistoryEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AiChatSessionsTable, List<AiChatSession>>
      _aiChatSessionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.aiChatSessions,
              aliasName: $_aliasNameGenerator(db.workoutSessions.id,
                  db.aiChatSessions.contextWorkoutSessionId));

  $$AiChatSessionsTableProcessedTableManager get aiChatSessionsRefs {
    final manager = $$AiChatSessionsTableTableManager($_db, $_db.aiChatSessions)
        .filter((f) => f.contextWorkoutSessionId.id
            .sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_aiChatSessionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sessionType => $composableBuilder(
      column: $table.sessionType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get perceivedExertion => $composableBuilder(
      column: $table.perceivedExertion,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> workoutExercisesRefs(
      Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.workoutSessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableFilterComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> recommendationHistoryEntriesRefs(
      Expression<bool> Function(
              $$RecommendationHistoryEntriesTableFilterComposer f)
          f) {
    final $$RecommendationHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.recommendationHistoryEntries,
            getReferencedColumn: (t) => t.workoutSessionId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$RecommendationHistoryEntriesTableFilterComposer(
                  $db: $db,
                  $table: $db.recommendationHistoryEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> aiChatSessionsRefs(
      Expression<bool> Function($$AiChatSessionsTableFilterComposer f) f) {
    final $$AiChatSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.contextWorkoutSessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableFilterComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sessionType => $composableBuilder(
      column: $table.sessionType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get perceivedExertion => $composableBuilder(
      column: $table.perceivedExertion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get sessionType => $composableBuilder(
      column: $table.sessionType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get perceivedExertion => $composableBuilder(
      column: $table.perceivedExertion, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> workoutExercisesRefs<T extends Object>(
      Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.workoutSessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> recommendationHistoryEntriesRefs<T extends Object>(
      Expression<T> Function(
              $$RecommendationHistoryEntriesTableAnnotationComposer a)
          f) {
    final $$RecommendationHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.recommendationHistoryEntries,
            getReferencedColumn: (t) => t.workoutSessionId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$RecommendationHistoryEntriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.recommendationHistoryEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> aiChatSessionsRefs<T extends Object>(
      Expression<T> Function($$AiChatSessionsTableAnnotationComposer a) f) {
    final $$AiChatSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.contextWorkoutSessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkoutSessionsTable,
    WorkoutSession,
    $$WorkoutSessionsTableFilterComposer,
    $$WorkoutSessionsTableOrderingComposer,
    $$WorkoutSessionsTableAnnotationComposer,
    $$WorkoutSessionsTableCreateCompanionBuilder,
    $$WorkoutSessionsTableUpdateCompanionBuilder,
    (WorkoutSession, $$WorkoutSessionsTableReferences),
    WorkoutSession,
    PrefetchHooks Function(
        {bool userProfileId,
        bool workoutExercisesRefs,
        bool recommendationHistoryEntriesRefs,
        bool aiChatSessionsRefs})> {
  $$WorkoutSessionsTableTableManager(
      _$AppDatabase db, $WorkoutSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> userProfileId = const Value.absent(),
            Value<int> startedAt = const Value.absent(),
            Value<int?> endedAt = const Value.absent(),
            Value<String> sessionType = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<int?> perceivedExertion = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutSessionsCompanion(
            id: id,
            userProfileId: userProfileId,
            startedAt: startedAt,
            endedAt: endedAt,
            sessionType: sessionType,
            notes: notes,
            perceivedExertion: perceivedExertion,
            source: source,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> userProfileId = const Value.absent(),
            required int startedAt,
            Value<int?> endedAt = const Value.absent(),
            required String sessionType,
            Value<String?> notes = const Value.absent(),
            Value<int?> perceivedExertion = const Value.absent(),
            required String source,
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutSessionsCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            startedAt: startedAt,
            endedAt: endedAt,
            sessionType: sessionType,
            notes: notes,
            perceivedExertion: perceivedExertion,
            source: source,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkoutSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {userProfileId = false,
              workoutExercisesRefs = false,
              recommendationHistoryEntriesRefs = false,
              aiChatSessionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (workoutExercisesRefs) db.workoutExercises,
                if (recommendationHistoryEntriesRefs)
                  db.recommendationHistoryEntries,
                if (aiChatSessionsRefs) db.aiChatSessions
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable: $$WorkoutSessionsTableReferences
                        ._userProfileIdTable(db),
                    referencedColumn: $$WorkoutSessionsTableReferences
                        ._userProfileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutExercisesRefs)
                    await $_getPrefetchedData<WorkoutSession,
                            $WorkoutSessionsTable, WorkoutExercise>(
                        currentTable: table,
                        referencedTable: $$WorkoutSessionsTableReferences
                            ._workoutExercisesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkoutSessionsTableReferences(db, table, p0)
                                .workoutExercisesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workoutSessionId == item.id),
                        typedResults: items),
                  if (recommendationHistoryEntriesRefs)
                    await $_getPrefetchedData<WorkoutSession,
                            $WorkoutSessionsTable, RecommendationHistoryEntry>(
                        currentTable: table,
                        referencedTable: $$WorkoutSessionsTableReferences
                            ._recommendationHistoryEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkoutSessionsTableReferences(db, table, p0)
                                .recommendationHistoryEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workoutSessionId == item.id),
                        typedResults: items),
                  if (aiChatSessionsRefs)
                    await $_getPrefetchedData<WorkoutSession,
                            $WorkoutSessionsTable, AiChatSession>(
                        currentTable: table,
                        referencedTable: $$WorkoutSessionsTableReferences
                            ._aiChatSessionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkoutSessionsTableReferences(db, table, p0)
                                .aiChatSessionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems.where(
                                (e) => e.contextWorkoutSessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkoutSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkoutSessionsTable,
    WorkoutSession,
    $$WorkoutSessionsTableFilterComposer,
    $$WorkoutSessionsTableOrderingComposer,
    $$WorkoutSessionsTableAnnotationComposer,
    $$WorkoutSessionsTableCreateCompanionBuilder,
    $$WorkoutSessionsTableUpdateCompanionBuilder,
    (WorkoutSession, $$WorkoutSessionsTableReferences),
    WorkoutSession,
    PrefetchHooks Function(
        {bool userProfileId,
        bool workoutExercisesRefs,
        bool recommendationHistoryEntriesRefs,
        bool aiChatSessionsRefs})>;
typedef $$WorkoutExercisesTableCreateCompanionBuilder
    = WorkoutExercisesCompanion Function({
  required String id,
  required String workoutSessionId,
  Value<String?> exerciseId,
  Value<String?> exerciseNameOverride,
  required int orderIndex,
  Value<String?> notes,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$WorkoutExercisesTableUpdateCompanionBuilder
    = WorkoutExercisesCompanion Function({
  Value<String> id,
  Value<String> workoutSessionId,
  Value<String?> exerciseId,
  Value<String?> exerciseNameOverride,
  Value<int> orderIndex,
  Value<String?> notes,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$WorkoutExercisesTableReferences extends BaseReferences<
    _$AppDatabase, $WorkoutExercisesTable, WorkoutExercise> {
  $$WorkoutExercisesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutSessionsTable _workoutSessionIdTable(_$AppDatabase db) =>
      db.workoutSessions.createAlias($_aliasNameGenerator(
          db.workoutExercises.workoutSessionId, db.workoutSessions.id));

  $$WorkoutSessionsTableProcessedTableManager get workoutSessionId {
    final $_column = $_itemColumn<String>('workout_session_id')!;

    final manager =
        $$WorkoutSessionsTableTableManager($_db, $_db.workoutSessions)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ExerciseCatalogEntriesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exerciseCatalogEntries.createAlias($_aliasNameGenerator(
          db.workoutExercises.exerciseId, db.exerciseCatalogEntries.id));

  $$ExerciseCatalogEntriesTableProcessedTableManager? get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id');
    if ($_column == null) return null;
    final manager = $$ExerciseCatalogEntriesTableTableManager(
            $_db, $_db.exerciseCatalogEntries)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$WorkoutSetsTable, List<WorkoutSet>>
      _workoutSetsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workoutSets,
              aliasName: $_aliasNameGenerator(
                  db.workoutExercises.id, db.workoutSets.workoutExerciseId));

  $$WorkoutSetsTableProcessedTableManager get workoutSetsRefs {
    final manager = $$WorkoutSetsTableTableManager($_db, $_db.workoutSets)
        .filter((f) =>
            f.workoutExerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkoutExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exerciseNameOverride => $composableBuilder(
      column: $table.exerciseNameOverride,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkoutSessionsTableFilterComposer get workoutSessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExerciseCatalogEntriesTableFilterComposer get exerciseId {
    final $$ExerciseCatalogEntriesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.exerciseId,
            referencedTable: $db.exerciseCatalogEntries,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ExerciseCatalogEntriesTableFilterComposer(
                  $db: $db,
                  $table: $db.exerciseCatalogEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<bool> workoutSetsRefs(
      Expression<bool> Function($$WorkoutSetsTableFilterComposer f) f) {
    final $$WorkoutSetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.workoutExerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exerciseNameOverride => $composableBuilder(
      column: $table.exerciseNameOverride,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkoutSessionsTableOrderingComposer get workoutSessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExerciseCatalogEntriesTableOrderingComposer get exerciseId {
    final $$ExerciseCatalogEntriesTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.exerciseId,
            referencedTable: $db.exerciseCatalogEntries,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ExerciseCatalogEntriesTableOrderingComposer(
                  $db: $db,
                  $table: $db.exerciseCatalogEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$WorkoutExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseNameOverride => $composableBuilder(
      column: $table.exerciseNameOverride, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkoutSessionsTableAnnotationComposer get workoutSessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExerciseCatalogEntriesTableAnnotationComposer get exerciseId {
    final $$ExerciseCatalogEntriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.exerciseId,
            referencedTable: $db.exerciseCatalogEntries,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ExerciseCatalogEntriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.exerciseCatalogEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> workoutSetsRefs<T extends Object>(
      Expression<T> Function($$WorkoutSetsTableAnnotationComposer a) f) {
    final $$WorkoutSetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.workoutExerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutExercisesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkoutExercisesTable,
    WorkoutExercise,
    $$WorkoutExercisesTableFilterComposer,
    $$WorkoutExercisesTableOrderingComposer,
    $$WorkoutExercisesTableAnnotationComposer,
    $$WorkoutExercisesTableCreateCompanionBuilder,
    $$WorkoutExercisesTableUpdateCompanionBuilder,
    (WorkoutExercise, $$WorkoutExercisesTableReferences),
    WorkoutExercise,
    PrefetchHooks Function(
        {bool workoutSessionId, bool exerciseId, bool workoutSetsRefs})> {
  $$WorkoutExercisesTableTableManager(
      _$AppDatabase db, $WorkoutExercisesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workoutSessionId = const Value.absent(),
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseNameOverride = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutExercisesCompanion(
            id: id,
            workoutSessionId: workoutSessionId,
            exerciseId: exerciseId,
            exerciseNameOverride: exerciseNameOverride,
            orderIndex: orderIndex,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workoutSessionId,
            Value<String?> exerciseId = const Value.absent(),
            Value<String?> exerciseNameOverride = const Value.absent(),
            required int orderIndex,
            Value<String?> notes = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutExercisesCompanion.insert(
            id: id,
            workoutSessionId: workoutSessionId,
            exerciseId: exerciseId,
            exerciseNameOverride: exerciseNameOverride,
            orderIndex: orderIndex,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkoutExercisesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {workoutSessionId = false,
              exerciseId = false,
              workoutSetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (workoutSetsRefs) db.workoutSets],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workoutSessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workoutSessionId,
                    referencedTable: $$WorkoutExercisesTableReferences
                        ._workoutSessionIdTable(db),
                    referencedColumn: $$WorkoutExercisesTableReferences
                        ._workoutSessionIdTable(db)
                        .id,
                  ) as T;
                }
                if (exerciseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.exerciseId,
                    referencedTable:
                        $$WorkoutExercisesTableReferences._exerciseIdTable(db),
                    referencedColumn: $$WorkoutExercisesTableReferences
                        ._exerciseIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutSetsRefs)
                    await $_getPrefetchedData<WorkoutExercise,
                            $WorkoutExercisesTable, WorkoutSet>(
                        currentTable: table,
                        referencedTable: $$WorkoutExercisesTableReferences
                            ._workoutSetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkoutExercisesTableReferences(db, table, p0)
                                .workoutSetsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.workoutExerciseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkoutExercisesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkoutExercisesTable,
    WorkoutExercise,
    $$WorkoutExercisesTableFilterComposer,
    $$WorkoutExercisesTableOrderingComposer,
    $$WorkoutExercisesTableAnnotationComposer,
    $$WorkoutExercisesTableCreateCompanionBuilder,
    $$WorkoutExercisesTableUpdateCompanionBuilder,
    (WorkoutExercise, $$WorkoutExercisesTableReferences),
    WorkoutExercise,
    PrefetchHooks Function(
        {bool workoutSessionId, bool exerciseId, bool workoutSetsRefs})>;
typedef $$WorkoutSetsTableCreateCompanionBuilder = WorkoutSetsCompanion
    Function({
  required String id,
  required String workoutExerciseId,
  required int setIndex,
  Value<int?> reps,
  Value<double?> weightKg,
  Value<int?> durationSeconds,
  Value<double?> distanceMeters,
  Value<int?> restSeconds,
  Value<double?> rpe,
  Value<bool> isWarmup,
  Value<int?> completedAt,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$WorkoutSetsTableUpdateCompanionBuilder = WorkoutSetsCompanion
    Function({
  Value<String> id,
  Value<String> workoutExerciseId,
  Value<int> setIndex,
  Value<int?> reps,
  Value<double?> weightKg,
  Value<int?> durationSeconds,
  Value<double?> distanceMeters,
  Value<int?> restSeconds,
  Value<double?> rpe,
  Value<bool> isWarmup,
  Value<int?> completedAt,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$WorkoutSetsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutSetsTable, WorkoutSet> {
  $$WorkoutSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutExercisesTable _workoutExerciseIdTable(_$AppDatabase db) =>
      db.workoutExercises.createAlias($_aliasNameGenerator(
          db.workoutSets.workoutExerciseId, db.workoutExercises.id));

  $$WorkoutExercisesTableProcessedTableManager get workoutExerciseId {
    final $_column = $_itemColumn<String>('workout_exercise_id')!;

    final manager =
        $$WorkoutExercisesTableTableManager($_db, $_db.workoutExercises)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WorkoutSetsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get setIndex => $composableBuilder(
      column: $table.setIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get restSeconds => $composableBuilder(
      column: $table.restSeconds, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isWarmup => $composableBuilder(
      column: $table.isWarmup, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WorkoutExercisesTableFilterComposer get workoutExerciseId {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutExerciseId,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableFilterComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get setIndex => $composableBuilder(
      column: $table.setIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightKg => $composableBuilder(
      column: $table.weightKg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get restSeconds => $composableBuilder(
      column: $table.restSeconds, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isWarmup => $composableBuilder(
      column: $table.isWarmup, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WorkoutExercisesTableOrderingComposer get workoutExerciseId {
    final $$WorkoutExercisesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutExerciseId,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableOrderingComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setIndex =>
      $composableBuilder(column: $table.setIndex, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds, builder: (column) => column);

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters, builder: (column) => column);

  GeneratedColumn<int> get restSeconds => $composableBuilder(
      column: $table.restSeconds, builder: (column) => column);

  GeneratedColumn<double> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<bool> get isWarmup =>
      $composableBuilder(column: $table.isWarmup, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WorkoutExercisesTableAnnotationComposer get workoutExerciseId {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutExerciseId,
        referencedTable: $db.workoutExercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutExercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkoutSetsTable,
    WorkoutSet,
    $$WorkoutSetsTableFilterComposer,
    $$WorkoutSetsTableOrderingComposer,
    $$WorkoutSetsTableAnnotationComposer,
    $$WorkoutSetsTableCreateCompanionBuilder,
    $$WorkoutSetsTableUpdateCompanionBuilder,
    (WorkoutSet, $$WorkoutSetsTableReferences),
    WorkoutSet,
    PrefetchHooks Function({bool workoutExerciseId})> {
  $$WorkoutSetsTableTableManager(_$AppDatabase db, $WorkoutSetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> workoutExerciseId = const Value.absent(),
            Value<int> setIndex = const Value.absent(),
            Value<int?> reps = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<double?> distanceMeters = const Value.absent(),
            Value<int?> restSeconds = const Value.absent(),
            Value<double?> rpe = const Value.absent(),
            Value<bool> isWarmup = const Value.absent(),
            Value<int?> completedAt = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutSetsCompanion(
            id: id,
            workoutExerciseId: workoutExerciseId,
            setIndex: setIndex,
            reps: reps,
            weightKg: weightKg,
            durationSeconds: durationSeconds,
            distanceMeters: distanceMeters,
            restSeconds: restSeconds,
            rpe: rpe,
            isWarmup: isWarmup,
            completedAt: completedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String workoutExerciseId,
            required int setIndex,
            Value<int?> reps = const Value.absent(),
            Value<double?> weightKg = const Value.absent(),
            Value<int?> durationSeconds = const Value.absent(),
            Value<double?> distanceMeters = const Value.absent(),
            Value<int?> restSeconds = const Value.absent(),
            Value<double?> rpe = const Value.absent(),
            Value<bool> isWarmup = const Value.absent(),
            Value<int?> completedAt = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkoutSetsCompanion.insert(
            id: id,
            workoutExerciseId: workoutExerciseId,
            setIndex: setIndex,
            reps: reps,
            weightKg: weightKg,
            durationSeconds: durationSeconds,
            distanceMeters: distanceMeters,
            restSeconds: restSeconds,
            rpe: rpe,
            isWarmup: isWarmup,
            completedAt: completedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkoutSetsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workoutExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (workoutExerciseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workoutExerciseId,
                    referencedTable: $$WorkoutSetsTableReferences
                        ._workoutExerciseIdTable(db),
                    referencedColumn: $$WorkoutSetsTableReferences
                        ._workoutExerciseIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WorkoutSetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkoutSetsTable,
    WorkoutSet,
    $$WorkoutSetsTableFilterComposer,
    $$WorkoutSetsTableOrderingComposer,
    $$WorkoutSetsTableAnnotationComposer,
    $$WorkoutSetsTableCreateCompanionBuilder,
    $$WorkoutSetsTableUpdateCompanionBuilder,
    (WorkoutSet, $$WorkoutSetsTableReferences),
    WorkoutSet,
    PrefetchHooks Function({bool workoutExerciseId})>;
typedef $$RecommendationHistoryEntriesTableCreateCompanionBuilder
    = RecommendationHistoryEntriesCompanion Function({
  required String id,
  Value<String?> userProfileId,
  Value<String?> workoutSessionId,
  required String modelName,
  Value<String?> promptVersion,
  Value<String?> inputSummary,
  required String recommendationJson,
  Value<String?> rationale,
  Value<bool?> accepted,
  Value<String?> feedback,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$RecommendationHistoryEntriesTableUpdateCompanionBuilder
    = RecommendationHistoryEntriesCompanion Function({
  Value<String> id,
  Value<String?> userProfileId,
  Value<String?> workoutSessionId,
  Value<String> modelName,
  Value<String?> promptVersion,
  Value<String?> inputSummary,
  Value<String> recommendationJson,
  Value<String?> rationale,
  Value<bool?> accepted,
  Value<String?> feedback,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$RecommendationHistoryEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $RecommendationHistoryEntriesTable,
        RecommendationHistoryEntry> {
  $$RecommendationHistoryEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.recommendationHistoryEntries.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager? get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id');
    if ($_column == null) return null;
    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkoutSessionsTable _workoutSessionIdTable(_$AppDatabase db) =>
      db.workoutSessions.createAlias($_aliasNameGenerator(
          db.recommendationHistoryEntries.workoutSessionId,
          db.workoutSessions.id));

  $$WorkoutSessionsTableProcessedTableManager? get workoutSessionId {
    final $_column = $_itemColumn<String>('workout_session_id');
    if ($_column == null) return null;
    final manager =
        $$WorkoutSessionsTableTableManager($_db, $_db.workoutSessions)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RecommendationHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationHistoryEntriesTable> {
  $$RecommendationHistoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelName => $composableBuilder(
      column: $table.modelName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get inputSummary => $composableBuilder(
      column: $table.inputSummary, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recommendationJson => $composableBuilder(
      column: $table.recommendationJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rationale => $composableBuilder(
      column: $table.rationale, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get accepted => $composableBuilder(
      column: $table.accepted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get feedback => $composableBuilder(
      column: $table.feedback, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableFilterComposer get workoutSessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecommendationHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationHistoryEntriesTable> {
  $$RecommendationHistoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelName => $composableBuilder(
      column: $table.modelName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get inputSummary => $composableBuilder(
      column: $table.inputSummary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recommendationJson => $composableBuilder(
      column: $table.recommendationJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rationale => $composableBuilder(
      column: $table.rationale, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get accepted => $composableBuilder(
      column: $table.accepted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get feedback => $composableBuilder(
      column: $table.feedback, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableOrderingComposer get workoutSessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecommendationHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationHistoryEntriesTable> {
  $$RecommendationHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion, builder: (column) => column);

  GeneratedColumn<String> get inputSummary => $composableBuilder(
      column: $table.inputSummary, builder: (column) => column);

  GeneratedColumn<String> get recommendationJson => $composableBuilder(
      column: $table.recommendationJson, builder: (column) => column);

  GeneratedColumn<String> get rationale =>
      $composableBuilder(column: $table.rationale, builder: (column) => column);

  GeneratedColumn<bool> get accepted =>
      $composableBuilder(column: $table.accepted, builder: (column) => column);

  GeneratedColumn<String> get feedback =>
      $composableBuilder(column: $table.feedback, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableAnnotationComposer get workoutSessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.workoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecommendationHistoryEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecommendationHistoryEntriesTable,
    RecommendationHistoryEntry,
    $$RecommendationHistoryEntriesTableFilterComposer,
    $$RecommendationHistoryEntriesTableOrderingComposer,
    $$RecommendationHistoryEntriesTableAnnotationComposer,
    $$RecommendationHistoryEntriesTableCreateCompanionBuilder,
    $$RecommendationHistoryEntriesTableUpdateCompanionBuilder,
    (RecommendationHistoryEntry, $$RecommendationHistoryEntriesTableReferences),
    RecommendationHistoryEntry,
    PrefetchHooks Function({bool userProfileId, bool workoutSessionId})> {
  $$RecommendationHistoryEntriesTableTableManager(
      _$AppDatabase db, $RecommendationHistoryEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationHistoryEntriesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationHistoryEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationHistoryEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> userProfileId = const Value.absent(),
            Value<String?> workoutSessionId = const Value.absent(),
            Value<String> modelName = const Value.absent(),
            Value<String?> promptVersion = const Value.absent(),
            Value<String?> inputSummary = const Value.absent(),
            Value<String> recommendationJson = const Value.absent(),
            Value<String?> rationale = const Value.absent(),
            Value<bool?> accepted = const Value.absent(),
            Value<String?> feedback = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecommendationHistoryEntriesCompanion(
            id: id,
            userProfileId: userProfileId,
            workoutSessionId: workoutSessionId,
            modelName: modelName,
            promptVersion: promptVersion,
            inputSummary: inputSummary,
            recommendationJson: recommendationJson,
            rationale: rationale,
            accepted: accepted,
            feedback: feedback,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> userProfileId = const Value.absent(),
            Value<String?> workoutSessionId = const Value.absent(),
            required String modelName,
            Value<String?> promptVersion = const Value.absent(),
            Value<String?> inputSummary = const Value.absent(),
            required String recommendationJson,
            Value<String?> rationale = const Value.absent(),
            Value<bool?> accepted = const Value.absent(),
            Value<String?> feedback = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecommendationHistoryEntriesCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            workoutSessionId: workoutSessionId,
            modelName: modelName,
            promptVersion: promptVersion,
            inputSummary: inputSummary,
            recommendationJson: recommendationJson,
            rationale: rationale,
            accepted: accepted,
            feedback: feedback,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RecommendationHistoryEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {userProfileId = false, workoutSessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable:
                        $$RecommendationHistoryEntriesTableReferences
                            ._userProfileIdTable(db),
                    referencedColumn:
                        $$RecommendationHistoryEntriesTableReferences
                            ._userProfileIdTable(db)
                            .id,
                  ) as T;
                }
                if (workoutSessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.workoutSessionId,
                    referencedTable:
                        $$RecommendationHistoryEntriesTableReferences
                            ._workoutSessionIdTable(db),
                    referencedColumn:
                        $$RecommendationHistoryEntriesTableReferences
                            ._workoutSessionIdTable(db)
                            .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RecommendationHistoryEntriesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $RecommendationHistoryEntriesTable,
        RecommendationHistoryEntry,
        $$RecommendationHistoryEntriesTableFilterComposer,
        $$RecommendationHistoryEntriesTableOrderingComposer,
        $$RecommendationHistoryEntriesTableAnnotationComposer,
        $$RecommendationHistoryEntriesTableCreateCompanionBuilder,
        $$RecommendationHistoryEntriesTableUpdateCompanionBuilder,
        (
          RecommendationHistoryEntry,
          $$RecommendationHistoryEntriesTableReferences
        ),
        RecommendationHistoryEntry,
        PrefetchHooks Function({bool userProfileId, bool workoutSessionId})>;
typedef $$AiChatSessionsTableCreateCompanionBuilder = AiChatSessionsCompanion
    Function({
  required String id,
  Value<String?> userProfileId,
  required String title,
  Value<String?> contextWorkoutSessionId,
  required int createdAt,
  required int updatedAt,
  Value<int?> archivedAt,
  Value<int> rowid,
});
typedef $$AiChatSessionsTableUpdateCompanionBuilder = AiChatSessionsCompanion
    Function({
  Value<String> id,
  Value<String?> userProfileId,
  Value<String> title,
  Value<String?> contextWorkoutSessionId,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> archivedAt,
  Value<int> rowid,
});

final class $$AiChatSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $AiChatSessionsTable, AiChatSession> {
  $$AiChatSessionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.aiChatSessions.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager? get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id');
    if ($_column == null) return null;
    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WorkoutSessionsTable _contextWorkoutSessionIdTable(
          _$AppDatabase db) =>
      db.workoutSessions.createAlias($_aliasNameGenerator(
          db.aiChatSessions.contextWorkoutSessionId, db.workoutSessions.id));

  $$WorkoutSessionsTableProcessedTableManager? get contextWorkoutSessionId {
    final $_column = $_itemColumn<String>('context_workout_session_id');
    if ($_column == null) return null;
    final manager =
        $$WorkoutSessionsTableTableManager($_db, $_db.workoutSessions)
            .filter((f) => f.id.sqlEquals($_column));
    final item =
        $_typedResult.readTableOrNull(_contextWorkoutSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AiChatMessagesTable, List<AiChatMessage>>
      _aiChatMessagesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.aiChatMessages,
              aliasName: $_aliasNameGenerator(
                  db.aiChatSessions.id, db.aiChatMessages.sessionId));

  $$AiChatMessagesTableProcessedTableManager get aiChatMessagesRefs {
    final manager = $$AiChatMessagesTableTableManager($_db, $_db.aiChatMessages)
        .filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_aiChatMessagesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AiChatSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $AiChatSessionsTable> {
  $$AiChatSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableFilterComposer get contextWorkoutSessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.contextWorkoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> aiChatMessagesRefs(
      Expression<bool> Function($$AiChatMessagesTableFilterComposer f) f) {
    final $$AiChatMessagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatMessages,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatMessagesTableFilterComposer(
              $db: $db,
              $table: $db.aiChatMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AiChatSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $AiChatSessionsTable> {
  $$AiChatSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableOrderingComposer get contextWorkoutSessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.contextWorkoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AiChatSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiChatSessionsTable> {
  $$AiChatSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WorkoutSessionsTableAnnotationComposer get contextWorkoutSessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.contextWorkoutSessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> aiChatMessagesRefs<T extends Object>(
      Expression<T> Function($$AiChatMessagesTableAnnotationComposer a) f) {
    final $$AiChatMessagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.aiChatMessages,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatMessagesTableAnnotationComposer(
              $db: $db,
              $table: $db.aiChatMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AiChatSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AiChatSessionsTable,
    AiChatSession,
    $$AiChatSessionsTableFilterComposer,
    $$AiChatSessionsTableOrderingComposer,
    $$AiChatSessionsTableAnnotationComposer,
    $$AiChatSessionsTableCreateCompanionBuilder,
    $$AiChatSessionsTableUpdateCompanionBuilder,
    (AiChatSession, $$AiChatSessionsTableReferences),
    AiChatSession,
    PrefetchHooks Function(
        {bool userProfileId,
        bool contextWorkoutSessionId,
        bool aiChatMessagesRefs})> {
  $$AiChatSessionsTableTableManager(
      _$AppDatabase db, $AiChatSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiChatSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiChatSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiChatSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> userProfileId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> contextWorkoutSessionId = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int?> archivedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AiChatSessionsCompanion(
            id: id,
            userProfileId: userProfileId,
            title: title,
            contextWorkoutSessionId: contextWorkoutSessionId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            archivedAt: archivedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> userProfileId = const Value.absent(),
            required String title,
            Value<String?> contextWorkoutSessionId = const Value.absent(),
            required int createdAt,
            required int updatedAt,
            Value<int?> archivedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AiChatSessionsCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            title: title,
            contextWorkoutSessionId: contextWorkoutSessionId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            archivedAt: archivedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AiChatSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {userProfileId = false,
              contextWorkoutSessionId = false,
              aiChatMessagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (aiChatMessagesRefs) db.aiChatMessages
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable:
                        $$AiChatSessionsTableReferences._userProfileIdTable(db),
                    referencedColumn: $$AiChatSessionsTableReferences
                        ._userProfileIdTable(db)
                        .id,
                  ) as T;
                }
                if (contextWorkoutSessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.contextWorkoutSessionId,
                    referencedTable: $$AiChatSessionsTableReferences
                        ._contextWorkoutSessionIdTable(db),
                    referencedColumn: $$AiChatSessionsTableReferences
                        ._contextWorkoutSessionIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (aiChatMessagesRefs)
                    await $_getPrefetchedData<AiChatSession,
                            $AiChatSessionsTable, AiChatMessage>(
                        currentTable: table,
                        referencedTable: $$AiChatSessionsTableReferences
                            ._aiChatMessagesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AiChatSessionsTableReferences(db, table, p0)
                                .aiChatMessagesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AiChatSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AiChatSessionsTable,
    AiChatSession,
    $$AiChatSessionsTableFilterComposer,
    $$AiChatSessionsTableOrderingComposer,
    $$AiChatSessionsTableAnnotationComposer,
    $$AiChatSessionsTableCreateCompanionBuilder,
    $$AiChatSessionsTableUpdateCompanionBuilder,
    (AiChatSession, $$AiChatSessionsTableReferences),
    AiChatSession,
    PrefetchHooks Function(
        {bool userProfileId,
        bool contextWorkoutSessionId,
        bool aiChatMessagesRefs})>;
typedef $$AiChatMessagesTableCreateCompanionBuilder = AiChatMessagesCompanion
    Function({
  required String id,
  required String sessionId,
  required String role,
  required String content,
  Value<String?> metadataJson,
  required int createdAt,
  Value<int> rowid,
});
typedef $$AiChatMessagesTableUpdateCompanionBuilder = AiChatMessagesCompanion
    Function({
  Value<String> id,
  Value<String> sessionId,
  Value<String> role,
  Value<String> content,
  Value<String?> metadataJson,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $$AiChatMessagesTableReferences
    extends BaseReferences<_$AppDatabase, $AiChatMessagesTable, AiChatMessage> {
  $$AiChatMessagesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AiChatSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.aiChatSessions.createAlias($_aliasNameGenerator(
          db.aiChatMessages.sessionId, db.aiChatSessions.id));

  $$AiChatSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$AiChatSessionsTableTableManager($_db, $_db.aiChatSessions)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AiChatMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $AiChatMessagesTable> {
  $$AiChatMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$AiChatSessionsTableFilterComposer get sessionId {
    final $$AiChatSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableFilterComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AiChatMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $AiChatMessagesTable> {
  $$AiChatMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$AiChatSessionsTableOrderingComposer get sessionId {
    final $$AiChatSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AiChatMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiChatMessagesTable> {
  $$AiChatMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
      column: $table.metadataJson, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AiChatSessionsTableAnnotationComposer get sessionId {
    final $$AiChatSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.aiChatSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AiChatSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.aiChatSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AiChatMessagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AiChatMessagesTable,
    AiChatMessage,
    $$AiChatMessagesTableFilterComposer,
    $$AiChatMessagesTableOrderingComposer,
    $$AiChatMessagesTableAnnotationComposer,
    $$AiChatMessagesTableCreateCompanionBuilder,
    $$AiChatMessagesTableUpdateCompanionBuilder,
    (AiChatMessage, $$AiChatMessagesTableReferences),
    AiChatMessage,
    PrefetchHooks Function({bool sessionId})> {
  $$AiChatMessagesTableTableManager(
      _$AppDatabase db, $AiChatMessagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiChatMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiChatMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiChatMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> sessionId = const Value.absent(),
            Value<String> role = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<String?> metadataJson = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AiChatMessagesCompanion(
            id: id,
            sessionId: sessionId,
            role: role,
            content: content,
            metadataJson: metadataJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String sessionId,
            required String role,
            required String content,
            Value<String?> metadataJson = const Value.absent(),
            required int createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AiChatMessagesCompanion.insert(
            id: id,
            sessionId: sessionId,
            role: role,
            content: content,
            metadataJson: metadataJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AiChatMessagesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $$AiChatMessagesTableReferences._sessionIdTable(db),
                    referencedColumn:
                        $$AiChatMessagesTableReferences._sessionIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AiChatMessagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AiChatMessagesTable,
    AiChatMessage,
    $$AiChatMessagesTableFilterComposer,
    $$AiChatMessagesTableOrderingComposer,
    $$AiChatMessagesTableAnnotationComposer,
    $$AiChatMessagesTableCreateCompanionBuilder,
    $$AiChatMessagesTableUpdateCompanionBuilder,
    (AiChatMessage, $$AiChatMessagesTableReferences),
    AiChatMessage,
    PrefetchHooks Function({bool sessionId})>;
typedef $$HealthSummarySnapshotsTableCreateCompanionBuilder
    = HealthSummarySnapshotsCompanion Function({
  required String id,
  Value<String?> userProfileId,
  required String source,
  required int capturedAt,
  Value<double?> restingHr,
  Value<double?> hrvMs,
  Value<int?> sleepMinutes,
  Value<int?> steps,
  Value<double?> activeEnergyKcal,
  Value<double?> readinessScore,
  Value<String?> rawPayloadJson,
  required int createdAt,
  Value<int> rowid,
});
typedef $$HealthSummarySnapshotsTableUpdateCompanionBuilder
    = HealthSummarySnapshotsCompanion Function({
  Value<String> id,
  Value<String?> userProfileId,
  Value<String> source,
  Value<int> capturedAt,
  Value<double?> restingHr,
  Value<double?> hrvMs,
  Value<int?> sleepMinutes,
  Value<int?> steps,
  Value<double?> activeEnergyKcal,
  Value<double?> readinessScore,
  Value<String?> rawPayloadJson,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $$HealthSummarySnapshotsTableReferences extends BaseReferences<
    _$AppDatabase, $HealthSummarySnapshotsTable, HealthSummarySnapshot> {
  $$HealthSummarySnapshotsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _userProfileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.healthSummarySnapshots.userProfileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager? get userProfileId {
    final $_column = $_itemColumn<String>('user_profile_id');
    if ($_column == null) return null;
    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$HealthSummarySnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthSummarySnapshotsTable> {
  $$HealthSummarySnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get restingHr => $composableBuilder(
      column: $table.restingHr, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get hrvMs => $composableBuilder(
      column: $table.hrvMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sleepMinutes => $composableBuilder(
      column: $table.sleepMinutes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get activeEnergyKcal => $composableBuilder(
      column: $table.activeEnergyKcal,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get readinessScore => $composableBuilder(
      column: $table.readinessScore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawPayloadJson => $composableBuilder(
      column: $table.rawPayloadJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get userProfileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HealthSummarySnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthSummarySnapshotsTable> {
  $$HealthSummarySnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source => $composableBuilder(
      column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get restingHr => $composableBuilder(
      column: $table.restingHr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get hrvMs => $composableBuilder(
      column: $table.hrvMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sleepMinutes => $composableBuilder(
      column: $table.sleepMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get steps => $composableBuilder(
      column: $table.steps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get activeEnergyKcal => $composableBuilder(
      column: $table.activeEnergyKcal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get readinessScore => $composableBuilder(
      column: $table.readinessScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawPayloadJson => $composableBuilder(
      column: $table.rawPayloadJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get userProfileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HealthSummarySnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthSummarySnapshotsTable> {
  $$HealthSummarySnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get capturedAt => $composableBuilder(
      column: $table.capturedAt, builder: (column) => column);

  GeneratedColumn<double> get restingHr =>
      $composableBuilder(column: $table.restingHr, builder: (column) => column);

  GeneratedColumn<double> get hrvMs =>
      $composableBuilder(column: $table.hrvMs, builder: (column) => column);

  GeneratedColumn<int> get sleepMinutes => $composableBuilder(
      column: $table.sleepMinutes, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<double> get activeEnergyKcal => $composableBuilder(
      column: $table.activeEnergyKcal, builder: (column) => column);

  GeneratedColumn<double> get readinessScore => $composableBuilder(
      column: $table.readinessScore, builder: (column) => column);

  GeneratedColumn<String> get rawPayloadJson => $composableBuilder(
      column: $table.rawPayloadJson, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get userProfileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userProfileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HealthSummarySnapshotsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HealthSummarySnapshotsTable,
    HealthSummarySnapshot,
    $$HealthSummarySnapshotsTableFilterComposer,
    $$HealthSummarySnapshotsTableOrderingComposer,
    $$HealthSummarySnapshotsTableAnnotationComposer,
    $$HealthSummarySnapshotsTableCreateCompanionBuilder,
    $$HealthSummarySnapshotsTableUpdateCompanionBuilder,
    (HealthSummarySnapshot, $$HealthSummarySnapshotsTableReferences),
    HealthSummarySnapshot,
    PrefetchHooks Function({bool userProfileId})> {
  $$HealthSummarySnapshotsTableTableManager(
      _$AppDatabase db, $HealthSummarySnapshotsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthSummarySnapshotsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthSummarySnapshotsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthSummarySnapshotsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> userProfileId = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<int> capturedAt = const Value.absent(),
            Value<double?> restingHr = const Value.absent(),
            Value<double?> hrvMs = const Value.absent(),
            Value<int?> sleepMinutes = const Value.absent(),
            Value<int?> steps = const Value.absent(),
            Value<double?> activeEnergyKcal = const Value.absent(),
            Value<double?> readinessScore = const Value.absent(),
            Value<String?> rawPayloadJson = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HealthSummarySnapshotsCompanion(
            id: id,
            userProfileId: userProfileId,
            source: source,
            capturedAt: capturedAt,
            restingHr: restingHr,
            hrvMs: hrvMs,
            sleepMinutes: sleepMinutes,
            steps: steps,
            activeEnergyKcal: activeEnergyKcal,
            readinessScore: readinessScore,
            rawPayloadJson: rawPayloadJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> userProfileId = const Value.absent(),
            required String source,
            required int capturedAt,
            Value<double?> restingHr = const Value.absent(),
            Value<double?> hrvMs = const Value.absent(),
            Value<int?> sleepMinutes = const Value.absent(),
            Value<int?> steps = const Value.absent(),
            Value<double?> activeEnergyKcal = const Value.absent(),
            Value<double?> readinessScore = const Value.absent(),
            Value<String?> rawPayloadJson = const Value.absent(),
            required int createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              HealthSummarySnapshotsCompanion.insert(
            id: id,
            userProfileId: userProfileId,
            source: source,
            capturedAt: capturedAt,
            restingHr: restingHr,
            hrvMs: hrvMs,
            sleepMinutes: sleepMinutes,
            steps: steps,
            activeEnergyKcal: activeEnergyKcal,
            readinessScore: readinessScore,
            rawPayloadJson: rawPayloadJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$HealthSummarySnapshotsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userProfileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (userProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userProfileId,
                    referencedTable: $$HealthSummarySnapshotsTableReferences
                        ._userProfileIdTable(db),
                    referencedColumn: $$HealthSummarySnapshotsTableReferences
                        ._userProfileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$HealthSummarySnapshotsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $HealthSummarySnapshotsTable,
        HealthSummarySnapshot,
        $$HealthSummarySnapshotsTableFilterComposer,
        $$HealthSummarySnapshotsTableOrderingComposer,
        $$HealthSummarySnapshotsTableAnnotationComposer,
        $$HealthSummarySnapshotsTableCreateCompanionBuilder,
        $$HealthSummarySnapshotsTableUpdateCompanionBuilder,
        (HealthSummarySnapshot, $$HealthSummarySnapshotsTableReferences),
        HealthSummarySnapshot,
        PrefetchHooks Function({bool userProfileId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$UserGoalPreferencesTableTableManager get userGoalPreferences =>
      $$UserGoalPreferencesTableTableManager(_db, _db.userGoalPreferences);
  $$InjuriesRestrictionsTableTableManager get injuriesRestrictions =>
      $$InjuriesRestrictionsTableTableManager(_db, _db.injuriesRestrictions);
  $$ApiKeyStatusMetadataTableTableManager get apiKeyStatusMetadata =>
      $$ApiKeyStatusMetadataTableTableManager(_db, _db.apiKeyStatusMetadata);
  $$ExerciseCatalogEntriesTableTableManager get exerciseCatalogEntries =>
      $$ExerciseCatalogEntriesTableTableManager(
          _db, _db.exerciseCatalogEntries);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$WorkoutExercisesTableTableManager get workoutExercises =>
      $$WorkoutExercisesTableTableManager(_db, _db.workoutExercises);
  $$WorkoutSetsTableTableManager get workoutSets =>
      $$WorkoutSetsTableTableManager(_db, _db.workoutSets);
  $$RecommendationHistoryEntriesTableTableManager
      get recommendationHistoryEntries =>
          $$RecommendationHistoryEntriesTableTableManager(
              _db, _db.recommendationHistoryEntries);
  $$AiChatSessionsTableTableManager get aiChatSessions =>
      $$AiChatSessionsTableTableManager(_db, _db.aiChatSessions);
  $$AiChatMessagesTableTableManager get aiChatMessages =>
      $$AiChatMessagesTableTableManager(_db, _db.aiChatMessages);
  $$HealthSummarySnapshotsTableTableManager get healthSummarySnapshots =>
      $$HealthSummarySnapshotsTableTableManager(
          _db, _db.healthSummarySnapshots);
}
