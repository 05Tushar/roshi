import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/models/exercise_model.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../controllers/workout_logger_controller.dart';
import '../models/workout_logger_state.dart';
import '../widgets/workout_exercise_card.dart';

class WorkoutLoggerScreen extends ConsumerStatefulWidget {
  const WorkoutLoggerScreen({super.key});

  @override
  ConsumerState<WorkoutLoggerScreen> createState() =>
      _WorkoutLoggerScreenState();
}

class _WorkoutLoggerScreenState extends ConsumerState<WorkoutLoggerScreen> {
  late final TextEditingController _sessionTypeController;
  late final TextEditingController _sessionNotesController;
  String? _syncedSessionId;

  @override
  void initState() {
    super.initState();
    _sessionTypeController = TextEditingController();
    _sessionNotesController = TextEditingController();
  }

  @override
  void dispose() {
    _sessionTypeController.dispose();
    _sessionNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<WorkoutLoggerState>(workoutLoggerControllerProvider,
        (previous, next) {
      if (!mounted) {
        return;
      }

      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(next.errorMessage!),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }

      if (next.infoMessage != null &&
          next.infoMessage != previous?.infoMessage) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(next.infoMessage!)));
      }
    });

    final state = ref.watch(workoutLoggerControllerProvider);
    final controller = ref.read(workoutLoggerControllerProvider.notifier);

    final session = state.activeSession;
    if (session != null) {
      if (_syncedSessionId != session.id ||
          _sessionTypeController.text.isEmpty) {
        _sessionTypeController.text = session.sessionType;
        _sessionNotesController.text = session.notes ?? '';
        _syncedSessionId = session.id;
      }
    } else if (_syncedSessionId != null) {
      _sessionTypeController.clear();
      _sessionNotesController.clear();
      _syncedSessionId = null;
    }

    return RoshiScaffold(
      title: 'Workout Logger',
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: controller.initialize,
              child: state.hasActiveSession
                  ? _ActiveWorkoutView(
                      state: state,
                      sessionTypeController: _sessionTypeController,
                      sessionNotesController: _sessionNotesController,
                      onSaveSessionMeta: () async {
                        await controller.updateSessionMetadata(
                          sessionType: _sessionTypeController.text,
                          notes: _sessionNotesController.text,
                        );
                      },
                      onOpenExercisePicker: () async {
                        await _openExercisePicker(
                          context,
                          state.catalog,
                          controller,
                        );
                      },
                    )
                  : _NoActiveWorkoutView(
                      isSaving: state.isSaving,
                      onStart: controller.startSession,
                      onReload: controller.initialize,
                    ),
            ),
    );
  }

  Future<void> _openExercisePicker(
    BuildContext context,
    List<ExerciseModel> catalog,
    WorkoutLoggerController controller,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final searchController = TextEditingController();
        var visible = catalog;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 8,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: searchController,
                      decoration: const InputDecoration(
                        labelText: 'Search exercise',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        final normalized = value.trim().toLowerCase();
                        setSheetState(() {
                          if (normalized.isEmpty) {
                            visible = catalog;
                            return;
                          }
                          visible = catalog
                              .where(
                                (item) =>
                                    item.name
                                        .toLowerCase()
                                        .contains(normalized) ||
                                    item.primaryMuscle
                                        .toLowerCase()
                                        .contains(normalized),
                              )
                              .toList(growable: false);
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    if (visible.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No matching exercises found.'),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: visible.length,
                          separatorBuilder: (_, __) => const Divider(height: 0),
                          itemBuilder: (context, index) {
                            final exercise = visible[index];
                            return ListTile(
                              title: Text(exercise.name),
                              subtitle: Text(
                                '${exercise.primaryMuscle} • ${exercise.equipment}',
                              ),
                              onTap: () async {
                                await controller.addExercise(exercise);
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                }
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _NoActiveWorkoutView extends StatelessWidget {
  const _NoActiveWorkoutView({
    required this.isSaving,
    required this.onStart,
    required this.onReload,
  });

  final bool isSaving;
  final Future<void> Function() onStart;
  final Future<void> Function() onReload;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No active workout',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Start a session to log exercises, reps, weight, RPE, and notes.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: isSaving ? null : onStart,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start workout'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onReload,
          icon: const Icon(Icons.refresh),
          label: const Text('Reload'),
        ),
      ],
    );
  }
}

class _ActiveWorkoutView extends ConsumerWidget {
  const _ActiveWorkoutView({
    required this.state,
    required this.sessionTypeController,
    required this.sessionNotesController,
    required this.onSaveSessionMeta,
    required this.onOpenExercisePicker,
  });

  final WorkoutLoggerState state;
  final TextEditingController sessionTypeController;
  final TextEditingController sessionNotesController;
  final Future<void> Function() onSaveSessionMeta;
  final Future<void> Function() onOpenExercisePicker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(workoutLoggerControllerProvider.notifier);
    final session = state.activeSession!;
    final details = state.sessionDetails;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'In-progress session',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Started: ${DateFormat('EEE, MMM d • hh:mm a').format(session.startedAt.toLocal())}',
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: sessionTypeController,
                  decoration: const InputDecoration(
                    labelText: 'Session type',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: sessionNotesController,
                  maxLines: 3,
                  minLines: 1,
                  decoration: const InputDecoration(
                    labelText: 'Session notes (optional)',
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: state.isSaving ? null : onSaveSessionMeta,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save session details'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: state.isSaving ? null : onOpenExercisePicker,
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Add exercise'),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: controller.initialize,
              icon: const Icon(Icons.refresh),
              label: const Text('Reload'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (details == null || details.exercises.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No exercises yet. Tap "Add exercise" to start logging sets.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          )
        else
          for (final item in details.exercises)
            WorkoutExerciseCard(
              title: controller.resolveExerciseName(
                item.exercise.exerciseId,
                item.exercise.exerciseNameOverride,
              ),
              exercise: item.exercise,
              sets: item.sets,
              isBusy: state.isSaving,
              onAddSet: () async {
                await controller.addSet(item.exercise.id);
              },
              onRemoveExercise: () async {
                await controller.removeExercise(item.exercise.id);
              },
              onSaveExerciseNotes: (notes) async {
                await controller.saveExerciseNotes(
                  workoutExerciseId: item.exercise.id,
                  notes: notes,
                );
              },
              onSaveSet: (set, reps, weightKg, rpe) async {
                await controller.saveSet(
                  workoutSetId: set.id,
                  setIndex: set.setIndex,
                  workoutExerciseId: item.exercise.id,
                  repsInput: reps,
                  weightInput: weightKg,
                  rpeInput: rpe,
                );
              },
              onDeleteSet: (set) async {
                await controller.removeSet(set.id);
              },
            ),
        const SizedBox(height: 6),
        FilledButton.icon(
          onPressed: state.isSaving ? null : controller.completeWorkout,
          icon: const Icon(Icons.flag_outlined),
          label: const Text('Complete workout'),
        ),
      ],
    );
  }
}
