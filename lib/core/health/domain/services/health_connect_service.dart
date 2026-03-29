import '../models/health_snapshot.dart';

enum HealthConnectAvailability {
  available,
  updateRequired,
  unavailable,
}

enum HealthConnectPermission {
  steps,
  sleep,
  exercise,
  calories,
  distance,
  heartRate,
}

class HealthConnectAvailabilityStatus {
  const HealthConnectAvailabilityStatus({
    required this.availability,
  });

  final HealthConnectAvailability availability;

  bool get isAvailable => availability == HealthConnectAvailability.available;
}

abstract class HealthConnectService {
  Future<HealthConnectAvailabilityStatus> checkAvailability();
  Future<Set<HealthConnectPermission>> getGrantedPermissions();
  Future<Set<HealthConnectPermission>> requestPermissions();
  Future<bool> openManageAccess();
  Future<HealthSnapshot> syncRecentData();
}
