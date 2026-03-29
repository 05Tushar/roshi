import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/ai/presentation/widgets/ai_key_management_card.dart';
import '../../../../core/health/domain/services/health_connect_service.dart';
import '../../../../core/ui/widgets/roshi_scaffold.dart';
import '../controllers/health_connect_controller.dart';
import '../models/health_connect_state.dart';

class IntegrationsScreen extends ConsumerWidget {
  const IntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final healthState = ref.watch(healthConnectControllerProvider);
    final healthController = ref.read(healthConnectControllerProvider.notifier);

    ref.listen<HealthConnectState>(healthConnectControllerProvider,
        (previous, next) {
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

    return RoshiScaffold(
      title: 'Integrations',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: healthState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Health Connect (Android)',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const Spacer(),
                            _StateChip(state: healthState.connectionState),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(_availabilityLabel(healthState.availability)),
                        const SizedBox(height: 6),
                        Text(
                          'Permissions: ${healthState.grantedPermissions.length}/${healthState.requiredPermissions.length}',
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Note: Health Connect permissions are managed inside Health Connect, not Android app permissions.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (healthState.lastSyncAt != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Last sync: ${DateFormat('EEE, MMM d • hh:mm a').format(healthState.lastSyncAt!.toLocal())}',
                          ),
                        ],
                        if (healthState.latestSnapshot != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            'Latest snapshot',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Sleep: ${healthState.latestSnapshot?.sleepMinutes ?? '-'} min • '
                            'Steps: ${healthState.latestSnapshot?.steps ?? '-'} • '
                            'Active kcal: ${healthState.latestSnapshot?.activeEnergyKcal?.toStringAsFixed(1) ?? '-'}',
                          ),
                        ],
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: healthController.initialize,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Recheck'),
                            ),
                            FilledButton.tonalIcon(
                              onPressed: healthState.availability ==
                                          HealthConnectAvailability.available &&
                                      !healthState.isRequestingPermissions
                                  ? healthController.requestPermissions
                                  : null,
                              icon: healthState.isRequestingPermissions
                                  ? const SizedBox(
                                      width: 14,
                                      height: 14,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.lock_open_outlined),
                              label: const Text('Grant permissions'),
                            ),
                            FilledButton.icon(
                              onPressed: healthState.connectionState ==
                                      HealthConnectionState.ready
                                  ? healthController.syncNow
                                  : null,
                              icon: healthState.connectionState ==
                                      HealthConnectionState.syncing
                                  ? const SizedBox(
                                      width: 14,
                                      height: 14,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.sync),
                              label: const Text('Sync now'),
                            ),
                            OutlinedButton.icon(
                              onPressed: healthController.openManageAccess,
                              icon: const Icon(Icons.open_in_new),
                              label: const Text('Manage access'),
                            ),
                          ],
                        ),
                        if (healthState.availability !=
                            HealthConnectAvailability.available) ...[
                          const SizedBox(height: 10),
                          Text(
                            'Health Connect is unavailable. Roshi will continue to work with manual logging only.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 12),
          const AiKeyManagementCard(
            title: 'Gemini API key',
            subtitle:
                'Manage your key securely. Roshi works without key, but AI recommendations require it.',
          ),
        ],
      ),
    );
  }

  String _availabilityLabel(HealthConnectAvailability availability) {
    switch (availability) {
      case HealthConnectAvailability.available:
        return 'Availability: Available';
      case HealthConnectAvailability.updateRequired:
        return 'Availability: Update required';
      case HealthConnectAvailability.unavailable:
        return 'Availability: Unavailable';
    }
  }
}

class _StateChip extends StatelessWidget {
  const _StateChip({
    required this.state,
  });

  final HealthConnectionState state;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (background, foreground, label) = switch (state) {
      HealthConnectionState.ready => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer,
          'Ready',
        ),
      HealthConnectionState.needsPermissions => (
          colorScheme.secondaryContainer,
          colorScheme.onSecondaryContainer,
          'Needs permissions',
        ),
      HealthConnectionState.syncing => (
          colorScheme.tertiaryContainer,
          colorScheme.onTertiaryContainer,
          'Syncing',
        ),
      HealthConnectionState.unavailable => (
          colorScheme.errorContainer,
          colorScheme.onErrorContainer,
          'Unavailable',
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
