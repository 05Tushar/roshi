class UserGoalPreferencesModel {
  const UserGoalPreferencesModel({
    required this.id,
    required this.userProfileId,
    required this.primaryGoal,
    required this.targetWorkoutsPerWeek,
    required this.preferredSessionMinutes,
    required this.equipmentAccess,
    required this.createdAt,
    required this.updatedAt,
    this.preferredSplit,
    this.aiSetupPrompt,
    this.notes,
  });

  final String id;
  final String userProfileId;
  final String primaryGoal;
  final int targetWorkoutsPerWeek;
  final int preferredSessionMinutes;
  final String? preferredSplit;
  final String? aiSetupPrompt;
  final List<String> equipmentAccess;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserGoalPreferencesModel copyWith({
    String? id,
    String? userProfileId,
    String? primaryGoal,
    int? targetWorkoutsPerWeek,
    int? preferredSessionMinutes,
    String? preferredSplit,
    String? aiSetupPrompt,
    List<String>? equipmentAccess,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserGoalPreferencesModel(
      id: id ?? this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      targetWorkoutsPerWeek:
          targetWorkoutsPerWeek ?? this.targetWorkoutsPerWeek,
      preferredSessionMinutes:
          preferredSessionMinutes ?? this.preferredSessionMinutes,
      preferredSplit: preferredSplit ?? this.preferredSplit,
      aiSetupPrompt: aiSetupPrompt ?? this.aiSetupPrompt,
      equipmentAccess: equipmentAccess ?? this.equipmentAccess,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'primaryGoal': primaryGoal,
      'targetWorkoutsPerWeek': targetWorkoutsPerWeek,
      'preferredSessionMinutes': preferredSessionMinutes,
      'preferredSplit': preferredSplit,
      'aiSetupPrompt': aiSetupPrompt,
      'equipmentAccess': equipmentAccess,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory UserGoalPreferencesModel.fromJson(Map<String, dynamic> json) {
    return UserGoalPreferencesModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String,
      primaryGoal: json['primaryGoal'] as String,
      targetWorkoutsPerWeek: json['targetWorkoutsPerWeek'] as int,
      preferredSessionMinutes: json['preferredSessionMinutes'] as int,
      preferredSplit: json['preferredSplit'] as String?,
      aiSetupPrompt: json['aiSetupPrompt'] as String?,
      equipmentAccess: (json['equipmentAccess'] as List<dynamic>)
          .map((item) => item as String)
          .toList(growable: false),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
