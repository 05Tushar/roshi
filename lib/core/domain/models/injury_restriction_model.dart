enum RestrictionType { injury, mobility, medical, preference }

enum RestrictionSeverity { low, medium, high }

class InjuryRestrictionModel {
  const InjuryRestrictionModel({
    required this.id,
    required this.userProfileId,
    required this.bodyRegion,
    required this.restrictionType,
    required this.severity,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.notes,
    this.startedAt,
    this.endedAt,
  });

  final String id;
  final String userProfileId;
  final String bodyRegion;
  final RestrictionType restrictionType;
  final RestrictionSeverity severity;
  final String? notes;
  final bool isActive;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'bodyRegion': bodyRegion,
      'restrictionType': restrictionType.name,
      'severity': severity.name,
      'notes': notes,
      'isActive': isActive,
      'startedAt': startedAt?.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory InjuryRestrictionModel.fromJson(Map<String, dynamic> json) {
    return InjuryRestrictionModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String,
      bodyRegion: json['bodyRegion'] as String,
      restrictionType: RestrictionType.values
          .where((item) => item.name == json['restrictionType'])
          .first,
      severity: RestrictionSeverity.values
          .where((item) => item.name == json['severity'])
          .first,
      notes: json['notes'] as String?,
      isActive: json['isActive'] as bool,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
