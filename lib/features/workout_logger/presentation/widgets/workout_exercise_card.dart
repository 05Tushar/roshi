import 'package:flutter/material.dart';

import '../../../../../core/domain/models/workout_exercise_model.dart';
import '../../../../../core/domain/models/workout_set_model.dart';
import 'set_entry_row.dart';

class WorkoutExerciseCard extends StatefulWidget {
  const WorkoutExerciseCard({
    required this.title,
    required this.exercise,
    required this.sets,
    required this.onAddSet,
    required this.onRemoveExercise,
    required this.onSaveExerciseNotes,
    required this.onSaveSet,
    required this.onDeleteSet,
    super.key,
    this.isBusy = false,
  });

  final String title;
  final WorkoutExerciseModel exercise;
  final List<WorkoutSetModel> sets;
  final VoidCallback onAddSet;
  final VoidCallback onRemoveExercise;
  final Future<void> Function(String notes) onSaveExerciseNotes;
  final Future<void> Function(
    WorkoutSetModel set,
    String reps,
    String weightKg,
    String rpe,
  ) onSaveSet;
  final Future<void> Function(WorkoutSetModel set) onDeleteSet;
  final bool isBusy;

  @override
  State<WorkoutExerciseCard> createState() => _WorkoutExerciseCardState();
}

class _WorkoutExerciseCardState extends State<WorkoutExerciseCard> {
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.exercise.notes ?? '');
  }

  @override
  void didUpdateWidget(covariant WorkoutExerciseCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exercise.updatedAt == widget.exercise.updatedAt) {
      return;
    }
    _notesController.text = widget.exercise.notes ?? '';
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sets = widget.sets.toList(growable: false)
      ..sort((a, b) => a.setIndex.compareTo(b.setIndex));

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Remove exercise',
                  onPressed: widget.isBusy ? null : widget.onRemoveExercise,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _notesController,
                    maxLines: 2,
                    minLines: 1,
                    decoration: const InputDecoration(
                      labelText: 'Exercise notes (optional)',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonal(
                  onPressed: widget.isBusy
                      ? null
                      : () async {
                          await widget
                              .onSaveExerciseNotes(_notesController.text);
                        },
                  child: const Text('Save'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (sets.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.surfaceContainerLowest,
                ),
                child: Text(
                  'No sets yet. Add your first set.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            for (final set in sets)
              SetEntryRow(
                key: ValueKey<String>('${widget.exercise.id}:${set.id}'),
                set: set,
                isBusy: widget.isBusy,
                onDelete: () async {
                  await widget.onDeleteSet(set);
                },
                onSave: ({
                  required String reps,
                  required String weightKg,
                  required String rpe,
                }) async {
                  await widget.onSaveSet(set, reps, weightKg, rpe);
                },
              ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: widget.isBusy ? null : widget.onAddSet,
                icon: const Icon(Icons.add),
                label: const Text('Add set'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
