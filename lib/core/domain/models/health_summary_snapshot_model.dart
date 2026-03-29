class HealthSummarySnapshotModel {
  const HealthSummarySnapshotModel({
    required this.id,
    required this.source,
    required this.capturedAt,
    required this.createdAt,
    this.userProfileId,
    this.restingHr,
    this.hrvMs,
    this.sleepMinutes,
    this.steps,
    this.activeEnergyKcal,
    this.readinessScore,
    this.rawPayloadJson,
  });

  final String id;
  final String? userProfileId;
  final String source;
  final DateTime capturedAt;
  final double? restingHr;
  final double? hrvMs;
  final int? sleepMinutes;
  final int? steps;
  final double? activeEnergyKcal;
  final double? readinessScore;
  final String? rawPayloadJson;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userProfileId': userProfileId,
      'source': source,
      'capturedAt': capturedAt.toIso8601String(),
      'restingHr': restingHr,
      'hrvMs': hrvMs,
      'sleepMinutes': sleepMinutes,
      'steps': steps,
      'activeEnergyKcal': activeEnergyKcal,
      'readinessScore': readinessScore,
      'rawPayloadJson': rawPayloadJson,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory HealthSummarySnapshotModel.fromJson(Map<String, dynamic> json) {
    return HealthSummarySnapshotModel(
      id: json['id'] as String,
      userProfileId: json['userProfileId'] as String?,
      source: json['source'] as String,
      capturedAt: DateTime.parse(json['capturedAt'] as String),
      restingHr: (json['restingHr'] as num?)?.toDouble(),
      hrvMs: (json['hrvMs'] as num?)?.toDouble(),
      sleepMinutes: json['sleepMinutes'] as int?,
      steps: json['steps'] as int?,
      activeEnergyKcal: (json['activeEnergyKcal'] as num?)?.toDouble(),
      readinessScore: (json['readinessScore'] as num?)?.toDouble(),
      rawPayloadJson: json['rawPayloadJson'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
