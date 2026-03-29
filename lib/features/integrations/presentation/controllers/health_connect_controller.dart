import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/health/domain/services/health_connect_service.dart';
import '../../../../core/health/domain/services/health_snapshot_store.dart';
import '../../../../core/health/providers/health_connect_providers.dart';
import '../models/health_connect_state.dart';

final healthConnectControllerProvider =
    StateNotifierProvider<HealthConnectController, HealthConnectState>((ref) {
  final controller = HealthConnectController(
    service: ref.watch(healthConnectServiceProvider),
    snapshotStore: ref.watch(healthSnapshotStoreProvider),
  );
  controller.initialize();
  return controller;
});

class HealthConnectController extends StateNotifier<HealthConnectState> {
  HealthConnectController({
    required HealthConnectService service,
    required HealthSnapshotStore snapshotStore,
  })  : _service = service,
        _snapshotStore = snapshotStore,
        super(HealthConnectState.initial());

  final HealthConnectService _service;
  final HealthSnapshotStore _snapshotStore;

  Future<void> initialize() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearInfo: true,
    );

    try {
      final availabilityStatus = await _service.checkAvailability();
      final granted = availabilityStatus.isAvailable
          ? await _service.getGrantedPermissions()
          : const <HealthConnectPermission>{};
      final latestSnapshot =
          await _snapshotStore.getLatestSnapshot(AppConstants.primaryUserId);

      state = state.copyWith(
        isLoading: false,
        availability: availabilityStatus.availability,
        grantedPermissions: granted,
        latestSnapshot: latestSnapshot,
        lastSyncAt: latestSnapshot?.capturedAt,
        connectionState: _resolveConnectionState(
          availability: availabilityStatus.availability,
          grantedPermissions: granted,
          isSyncing: false,
        ),
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Could not load Health Connect state.',
      );
    }
  }

  Future<void> requestPermissions() async {
    if (state.availability != HealthConnectAvailability.available) {
      state = state.copyWith(
        errorMessage: 'Health Connect is not available on this device.',
      );
      return;
    }

    state = state.copyWith(
      isRequestingPermissions: true,
      clearError: true,
      clearInfo: true,
    );

    try {
      final previous = state.grantedPermissions;
      final granted = await _service.requestPermissions();
      state = state.copyWith(
        isRequestingPermissions: false,
        grantedPermissions: granted,
        connectionState: _resolveConnectionState(
          availability: state.availability,
          grantedPermissions: granted,
          isSyncing: false,
        ),
        infoMessage: granted.containsAll(state.requiredPermissions.toSet())
            ? 'Health permissions granted.'
            : previous.length == granted.length
                ? 'No permission changes detected. If prompt did not appear, use Manage access.'
                : 'Permissions updated. Some data may remain unavailable.',
      );
    } catch (_) {
      state = state.copyWith(
        isRequestingPermissions: false,
        errorMessage:
            'Permission request failed. Please try again from Integrations.',
      );
    }
  }

  Future<void> syncNow() async {
    if (state.availability != HealthConnectAvailability.available) {
      state = state.copyWith(
        errorMessage: 'Health Connect is unavailable on this device.',
      );
      return;
    }
    if (!state.hasAllPermissions) {
      state = state.copyWith(
        errorMessage: 'Grant Health Connect permissions before syncing.',
      );
      return;
    }

    state = state.copyWith(
      connectionState: HealthConnectionState.syncing,
      clearError: true,
      clearInfo: true,
    );

    try {
      final snapshot = await _service.syncRecentData();
      await _snapshotStore.persistSnapshot(
        userId: AppConstants.primaryUserId,
        snapshot: snapshot,
      );
      final latestSnapshot =
          await _snapshotStore.getLatestSnapshot(AppConstants.primaryUserId);

      state = state.copyWith(
        latestSnapshot: latestSnapshot,
        lastSyncAt: latestSnapshot?.capturedAt ?? snapshot.syncedAt,
        connectionState: _resolveConnectionState(
          availability: state.availability,
          grantedPermissions: state.grantedPermissions,
          isSyncing: false,
        ),
        infoMessage: 'Health data synced successfully.',
      );
    } catch (_) {
      state = state.copyWith(
        connectionState: _resolveConnectionState(
          availability: state.availability,
          grantedPermissions: state.grantedPermissions,
          isSyncing: false,
        ),
        errorMessage:
            'Sync failed. Check Health Connect permissions and retry.',
      );
    }
  }

  Future<void> openManageAccess() async {
    try {
      final opened = await _service.openManageAccess();
      if (!opened) {
        state = state.copyWith(
          errorMessage:
              'Could not open Health Connect settings on this device.',
        );
      }
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Failed to open Health Connect settings.',
      );
    }
  }

  void clearMessages() {
    state = state.copyWith(clearError: true, clearInfo: true);
  }

  HealthConnectionState _resolveConnectionState({
    required HealthConnectAvailability availability,
    required Set<HealthConnectPermission> grantedPermissions,
    required bool isSyncing,
  }) {
    if (isSyncing) {
      return HealthConnectionState.syncing;
    }
    if (availability != HealthConnectAvailability.available) {
      return HealthConnectionState.unavailable;
    }
    if (!grantedPermissions
        .containsAll(HealthConnectPermission.values.toSet())) {
      return HealthConnectionState.needsPermissions;
    }
    return HealthConnectionState.ready;
  }
}
