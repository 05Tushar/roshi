import '../../../../core/domain/models/health_summary_snapshot_model.dart';
import '../../../../core/health/domain/services/health_connect_service.dart';

enum HealthConnectionState {
  unavailable,
  needsPermissions,
  ready,
  syncing,
}

class HealthConnectState {
  const HealthConnectState({
    required this.isLoading,
    required this.isRequestingPermissions,
    required this.availability,
    required this.grantedPermissions,
    required this.requiredPermissions,
    required this.connectionState,
    this.lastSyncAt,
    this.latestSnapshot,
    this.errorMessage,
    this.infoMessage,
  });

  factory HealthConnectState.initial() {
    return const HealthConnectState(
      isLoading: true,
      isRequestingPermissions: false,
      availability: HealthConnectAvailability.unavailable,
      grantedPermissions: <HealthConnectPermission>{},
      requiredPermissions: HealthConnectPermission.values,
      connectionState: HealthConnectionState.unavailable,
    );
  }

  final bool isLoading;
  final bool isRequestingPermissions;
  final HealthConnectAvailability availability;
  final Set<HealthConnectPermission> grantedPermissions;
  final List<HealthConnectPermission> requiredPermissions;
  final HealthConnectionState connectionState;
  final DateTime? lastSyncAt;
  final HealthSummarySnapshotModel? latestSnapshot;
  final String? errorMessage;
  final String? infoMessage;

  bool get hasAllPermissions =>
      grantedPermissions.containsAll(requiredPermissions.toSet());

  HealthConnectState copyWith({
    bool? isLoading,
    bool? isRequestingPermissions,
    HealthConnectAvailability? availability,
    Set<HealthConnectPermission>? grantedPermissions,
    List<HealthConnectPermission>? requiredPermissions,
    HealthConnectionState? connectionState,
    DateTime? lastSyncAt,
    HealthSummarySnapshotModel? latestSnapshot,
    String? errorMessage,
    String? infoMessage,
    bool clearError = false,
    bool clearInfo = false,
  }) {
    return HealthConnectState(
      isLoading: isLoading ?? this.isLoading,
      isRequestingPermissions:
          isRequestingPermissions ?? this.isRequestingPermissions,
      availability: availability ?? this.availability,
      grantedPermissions: grantedPermissions ?? this.grantedPermissions,
      requiredPermissions: requiredPermissions ?? this.requiredPermissions,
      connectionState: connectionState ?? this.connectionState,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      latestSnapshot: latestSnapshot ?? this.latestSnapshot,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      infoMessage: clearInfo ? null : (infoMessage ?? this.infoMessage),
    );
  }
}
