# Roshi Health Connect Bridge (Android)

This package isolates Android-only Health Connect ingestion behind a Flutter
MethodChannel so the rest of the app stays platform-agnostic.

## Files

- `HealthConnectGateway.kt`: Direct interaction with `HealthConnectClient`
  for availability, permissions, and recent health data reads.
- `HealthConnectBridge.kt`: MethodChannel bridge (`roshi/health_connect`) used
  by Flutter (`core/health/data/method_channel_health_connect_service.dart`).

## Channel contract

Methods exposed to Flutter:

- `checkAvailability`
- `getGrantedPermissions`
- `requestPermissions`
- `openManageAccess`
- `syncRecentData`

The bridge returns simple maps/lists so Dart can deserialize without Android
types leaking into feature/UI layers.
