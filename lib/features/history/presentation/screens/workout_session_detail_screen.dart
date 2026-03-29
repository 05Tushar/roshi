import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/domain/models/workout_set_model.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../providers/workout_history_providers.dart';

class WorkoutSessionDetailScreen extends ConsumerWidget {
  const WorkoutSessionDetailScreen({
    required this.sessionId,
    super.key,
  });

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailsAsync = ref.watch(sessionDetailViewProvider(sessionId));

    return RoshiScaffold(
      title: 'Session Detail',
      showBottomNav: false,
      body: detailsAsync.when(
        data: (value) {
          if (value == null) {
            return const Center(
              child: Text('Session not found.'),
            );
          }

          final details = value.details;
          final session = details.session;
          final startedAt = session.startedAt.toLocal();
          final endedAt = session.endedAt?.toLocal();
          final duration = endedAt?.difference(startedAt);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.sessionType,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Started: ${DateFormat('EEE, MMM d • hh:mm a').format(startedAt)}',
                      ),
                      Text(
                        endedAt == null
                            ? 'Ended: In progress'
                            : 'Ended: ${DateFormat('EEE, MMM d • hh:mm a').format(endedAt)}',
                      ),
                      Text(
                        duration == null
                            ? 'Duration: -'
                            : 'Duration: ${duration.inMinutes} min',
                      ),
                      if (session.notes != null &&
                          session.notes!.trim().isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Notes',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(session.notes!),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (details.exercises.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No exercises in this session.'),
                  ),
                )
              else
                for (final item in details.exercises) ...[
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
                                  _resolveExerciseName(
                                    exerciseId: item.exercise.exerciseId,
                                    fallback:
                                        item.exercise.exerciseNameOverride,
                                    namesById: value.exerciseNamesById,
                                  ),
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                              if (item.exercise.exerciseId != null)
                                IconButton(
                                  tooltip: 'View exercise history',
                                  onPressed: () {
                                    context.go(
                                      AppRoutes.exerciseHistoryPath(
                                        item.exercise.exerciseId!,
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.show_chart),
                                ),
                            ],
                          ),
                          if (item.exercise.notes != null &&
                              item.exercise.notes!.trim().isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              item.exercise.notes!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                          const SizedBox(height: 8),
                          if (item.sets.isEmpty)
                            const Text('No sets logged.')
                          else
                            for (final set in item.sets)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  _formatSet(set),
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
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 44),
                const SizedBox(height: 12),
                const Text('Could not load session detail.'),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () =>
                      ref.invalidate(sessionDetailViewProvider(sessionId)),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _resolveExerciseName({
    required String? exerciseId,
    required String? fallback,
    required Map<String, String> namesById,
  }) {
    if (exerciseId != null && namesById.containsKey(exerciseId)) {
      return namesById[exerciseId]!;
    }
    if (fallback != null && fallback.trim().isNotEmpty) {
      return fallback.trim();
    }
    return 'Exercise';
  }

  String _formatSet(WorkoutSetModel set) {
    final repsPart = set.reps == null ? '-' : '${set.reps} reps';
    final weightPart = set.weightKg == null ? '-' : '${set.weightKg} kg';
    final rpePart = set.rpe == null ? '-' : set.rpe!.toStringAsFixed(1);
    return 'Set ${set.setIndex}: $repsPart • $weightPart • RPE $rpePart';
  }
}
