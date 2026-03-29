enum BiologicalSex { male, female, nonBinary, undisclosed }

enum TrainingExperienceLevel { beginner, intermediate, advanced }

class UserProfileModel {
  const UserProfileModel({
    required this.id,
    required this.displayName,
    required this.createdAt,
    required this.updatedAt,
    this.age,
    this.heightCm,
    this.weightKg,
    this.biologicalSex,
    this.trainingExperience,
  });

  final String id;
  final String displayName;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final BiologicalSex? biologicalSex;
  final TrainingExperienceLevel? trainingExperience;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfileModel copyWith({
    String? id,
    String? displayName,
    int? age,
    double? heightCm,
    double? weightKg,
    BiologicalSex? biologicalSex,
    TrainingExperienceLevel? trainingExperience,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfileModel(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      trainingExperience: trainingExperience ?? this.trainingExperience,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'age': age,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'biologicalSex': biologicalSex?.name,
      'trainingExperience': trainingExperience?.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      age: json['age'] as int?,
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      biologicalSex: _sexFromName(json['biologicalSex'] as String?),
      trainingExperience: _experienceFromName(
        json['trainingExperience'] as String?,
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  static BiologicalSex? _sexFromName(String? value) {
    if (value == null) return null;
    return BiologicalSex.values.where((v) => v.name == value).firstOrNull;
  }

  static TrainingExperienceLevel? _experienceFromName(String? value) {
    if (value == null) return null;
    return TrainingExperienceLevel.values
        .where((v) => v.name == value)
        .firstOrNull;
  }
}

extension _FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
