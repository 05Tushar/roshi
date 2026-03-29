import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../providers/workout_history_providers.dart';

class ExerciseHistoryScreen extends ConsumerWidget {
  const ExerciseHistoryScreen({
    required this.exerciseId,
    super.key,
  });

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exerciseAsync = ref.watch(exerciseCatalogEntryProvider(exerciseId));
    final entriesAsync = ref.watch(exerciseHistoryEntriesProvider(exerciseId));

    return RoshiScaffold(
      title: 'Exercise History',
      showBottomNav: false,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          exerciseAsync.when(
            data: (exercise) {
              if (exercise == null) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Exercise not found in catalog.'),
                  ),
                );
              }

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exercise.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${exercise.primaryMuscle} • ${exercise.equipment} • ${exercise.movementPattern}',
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exercise.instructions,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              );
            },
            loading: () => const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (_, __) => const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Could not load exercise details.'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          entriesAsync.when(
            data: (entries) {
              if (entries.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No history for this exercise yet.'),
                  ),
                );
              }

              return Column(
                children: [
                  for (final entry in entries) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    DateFormat('EEE, MMM d • hh:mm a').format(
                                        entry.sessionStartedAt.toLocal()),
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.go(
                                      AppRoutes.workoutSessionDetailPath(
                                        entry.sessionId,
                                      ),
                                    );
                                  },
                                  child: const Text('Session'),
                                ),
                              ],
                            ),
                            Text('${entry.sets.length} sets'),
                            Text(
                              'Best weight: ${entry.bestWeightKg?.toStringAsFixed(1) ?? '-'} kg',
                            ),
                            Text(
                              'Total volume: ${entry.totalVolumeKg.toStringAsFixed(1)} kg',
                            ),
                            const SizedBox(height: 8),
                            for (final set in entry.sets)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  'Set ${set.setIndex}: '
                                  '${set.reps ?? '-'} reps, '
                                  '${set.weightKg ?? '-'} kg, '
                                  'RPE ${set.rpe?.toStringAsFixed(1) ?? '-'}',
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              );
            },
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (_, __) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Could not load exercise history.'),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => ref.invalidate(
                          exerciseHistoryEntriesProvider(exerciseId)),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
