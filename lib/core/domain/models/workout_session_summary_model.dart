import 'workout_session_model.dart';

class WorkoutSessionSummaryModel {
  const WorkoutSessionSummaryModel({
    required this.session,
    required this.exerciseCount,
    required this.setCount,
    required this.totalVolumeKg,
  });

  final WorkoutSessionModel session;
  final int exerciseCount;
  final int setCount;
  final double totalVolumeKg;

  Duration? get duration {
    final endedAt = session.endedAt;
    if (endedAt == null) {
      return null;
    }
    return endedAt.difference(session.startedAt);
  }
}
