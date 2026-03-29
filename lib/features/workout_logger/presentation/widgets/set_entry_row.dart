import 'package:flutter/material.dart';

import '../../../../../core/domain/models/workout_set_model.dart';

class SetEntryRow extends StatefulWidget {
  const SetEntryRow({
    required this.set,
    required this.onSave,
    required this.onDelete,
    super.key,
    this.isBusy = false,
  });

  final WorkoutSetModel set;
  final Future<void> Function({
    required String reps,
    required String weightKg,
    required String rpe,
  }) onSave;
  final VoidCallback onDelete;
  final bool isBusy;

  @override
  State<SetEntryRow> createState() => _SetEntryRowState();
}

class _SetEntryRowState extends State<SetEntryRow> {
  late final TextEditingController _repsController;
  late final TextEditingController _weightController;
  late final TextEditingController _rpeController;

  @override
  void initState() {
    super.initState();
    _repsController = TextEditingController(text: _formatInt(widget.set.reps));
    _weightController =
        TextEditingController(text: _formatDouble(widget.set.weightKg));
    _rpeController = TextEditingController(text: _formatDouble(widget.set.rpe));
  }

  @override
  void didUpdateWidget(covariant SetEntryRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.set.updatedAt == widget.set.updatedAt) {
      return;
    }
    _repsController.text = _formatInt(widget.set.reps);
    _weightController.text = _formatDouble(widget.set.weightKg);
    _rpeController.text = _formatDouble(widget.set.rpe);
  }

  @override
  void dispose() {
    _repsController.dispose();
    _weightController.dispose();
    _rpeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final smallStyle = Theme.of(context).textTheme.bodySmall;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(label: Text('Set ${widget.set.setIndex}')),
                const Spacer(),
                IconButton(
                  tooltip: 'Delete set',
                  onPressed: widget.isBusy ? null : widget.onDelete,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                SizedBox(
                  width: 96,
                  child: TextField(
                    controller: _repsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Reps',
                    ),
                  ),
                ),
                SizedBox(
                  width: 110,
                  child: TextField(
                    controller: _weightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Weight (kg)',
                    ),
                  ),
                ),
                SizedBox(
                  width: 96,
                  child: TextField(
                    controller: _rpeController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'RPE',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                FilledButton.tonalIcon(
                  onPressed: widget.isBusy
                      ? null
                      : () async {
                          await widget.onSave(
                            reps: _repsController.text,
                            weightKg: _weightController.text,
                            rpe: _rpeController.text,
                          );
                        },
                  icon: const Icon(Icons.check),
                  label: const Text('Save set'),
                ),
                const SizedBox(width: 10),
                if (widget.set.completedAt != null)
                  Text(
                    'Updated ${_formatTime(widget.set.completedAt!)}',
                    style: smallStyle,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatInt(int? value) => value == null ? '' : value.toString();

  String _formatDouble(double? value) {
    if (value == null) {
      return '';
    }
    if (value.truncateToDouble() == value) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }

  String _formatTime(DateTime value) {
    final hour = value.hour.toString().padLeft(2, '0');
    final minute = value.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
