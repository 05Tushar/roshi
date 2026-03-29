class WorkoutLogEntry {
  const WorkoutLogEntry({
    required this.id,
    required this.startedAtIso,
    required this.durationMinutes,
    required this.notes,
  });

  final String id;
  final String startedAtIso;
  final int durationMinutes;
  final String notes;
}
