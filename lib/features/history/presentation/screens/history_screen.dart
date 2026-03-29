import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/app_routes.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../providers/workout_history_providers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(workoutHistoryProvider);
    final exercisesAsync = ref.watch(exerciseHistorySummariesProvider);

    return RoshiScaffold(
      title: 'Workout History',
      showBottomNav: true,
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Sessions'),
                Tab(text: 'Exercises'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  sessionsAsync.when(
                    data: (sessions) {
                      if (sessions.isEmpty) {
                        return const _EmptyState(
                          title: 'No sessions yet',
                          description:
                              'Completed workouts will appear here once you finish a session.',
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: sessions.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = sessions[index];
                          final startedLabel =
                              DateFormat('EEE, MMM d • hh:mm a')
                                  .format(item.session.startedAt.toLocal());
                          final duration = item.duration;
                          final durationLabel = duration == null
                              ? 'In progress'
                              : '${duration.inMinutes} min';
                          return Card(
                            child: ListTile(
                              title: Text(item.session.sessionType),
                              subtitle: Text(
                                '$startedLabel\n'
                                '${item.exerciseCount} exercises • ${item.setCount} sets • $durationLabel',
                              ),
                              isThreeLine: true,
                              trailing: Text(
                                '${item.totalVolumeKg.toStringAsFixed(0)} kg',
                              ),
                              onTap: () {
                                context.go(
                                  AppRoutes.workoutSessionDetailPath(
                                    item.session.id,
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, _) => _ErrorState(
                      message: 'Could not load workout sessions.',
                      onRetry: () {
                        ref.invalidate(workoutHistoryProvider);
                      },
                    ),
                  ),
                  exercisesAsync.when(
                    data: (items) {
                      if (items.isEmpty) {
                        return const _EmptyState(
                          title: 'No exercise history yet',
                          description:
                              'When you log workouts, per-exercise history will show here.',
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final lastDate = item.lastPerformedAt == null
                              ? 'Never'
                              : DateFormat('MMM d, yyyy')
                                  .format(item.lastPerformedAt!.toLocal());
                          return Card(
                            child: ListTile(
                              title: Text(item.exerciseName),
                              subtitle: Text(
                                '${item.sessionsCount} sessions • ${item.totalSets} sets\nLast: $lastDate',
                              ),
                              isThreeLine: true,
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                context.go(
                                  AppRoutes.exerciseHistoryPath(
                                      item.exerciseId),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, _) => _ErrorState(
                      message: 'Could not load exercise history.',
                      onRetry: () {
                        ref.invalidate(exerciseHistorySummariesProvider);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 44),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 44),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
