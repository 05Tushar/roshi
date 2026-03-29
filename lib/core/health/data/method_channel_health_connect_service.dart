import 'dart:io';

import 'package:flutter/services.dart';

import '../domain/models/health_snapshot.dart';
import '../domain/services/health_connect_service.dart';

class MethodChannelHealthConnectService implements HealthConnectService {
  MethodChannelHealthConnectService([MethodChannel? channel])
      : _channel = channel ?? const MethodChannel(_channelName);

  static const String _channelName = 'roshi/health_connect';
  final MethodChannel _channel;

  @override
  Future<HealthConnectAvailabilityStatus> checkAvailability() async {
    if (!Platform.isAndroid) {
      return const HealthConnectAvailabilityStatus(
        availability: HealthConnectAvailability.unavailable,
      );
    }

    final result = await _channel.invokeMethod<Map<Object?, Object?>>(
      'checkAvailability',
    );
    final raw = (result?['availability'] as String?) ?? 'unavailable';
    return HealthConnectAvailabilityStatus(
      availability: _mapAvailability(raw),
    );
  }

  @override
  Future<Set<HealthConnectPermission>> getGrantedPermissions() async {
    if (!Platform.isAndroid) {
      return const <HealthConnectPermission>{};
    }
    final result = await _channel.invokeMethod<Map<Object?, Object?>>(
      'getGrantedPermissions',
    );
    final items =
        (result?['grantedPermissions'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<String>();
    return items
        .map(_mapPermission)
        .whereType<HealthConnectPermission>()
        .toSet();
  }

  @override
  Future<Set<HealthConnectPermission>> requestPermissions() async {
    if (!Platform.isAndroid) {
      return const <HealthConnectPermission>{};
    }
    final result = await _channel.invokeMethod<Map<Object?, Object?>>(
      'requestPermissions',
    );
    final items =
        (result?['grantedPermissions'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<String>();
    return items
        .map(_mapPermission)
        .whereType<HealthConnectPermission>()
        .toSet();
  }

  @override
  Future<bool> openManageAccess() async {
    if (!Platform.isAndroid) {
      return false;
    }
    final result = await _channel.invokeMethod<Map<Object?, Object?>>(
      'openManageAccess',
    );
    return (result?['opened'] as bool?) ?? false;
  }

  @override
  Future<HealthSnapshot> syncRecentData() async {
    if (!Platform.isAndroid) {
      throw UnsupportedError('Health Connect is only available on Android.');
    }
    final result = await _channel.invokeMethod<Map<Object?, Object?>>(
      'syncRecentData',
    );
    if (result == null) {
      throw PlatformException(
        code: 'sync_failed',
        message: 'No data returned from Android Health Connect bridge.',
      );
    }
    return HealthSnapshot.fromMap(result);
  }

  HealthConnectAvailability _mapAvailability(String value) {
    switch (value) {
      case 'available':
        return HealthConnectAvailability.available;
      case 'update_required':
        return HealthConnectAvailability.updateRequired;
      case 'unavailable':
      default:
        return HealthConnectAvailability.unavailable;
    }
  }

  HealthConnectPermission? _mapPermission(String value) {
    switch (value) {
      case 'steps':
        return HealthConnectPermission.steps;
      case 'sleep':
        return HealthConnectPermission.sleep;
      case 'exercise':
        return HealthConnectPermission.exercise;
      case 'calories':
        return HealthConnectPermission.calories;
      case 'distance':
        return HealthConnectPermission.distance;
      case 'heart_rate':
        return HealthConnectPermission.heartRate;
      default:
        return null;
    }
  }
}

class UnsupportedHealthConnectService implements HealthConnectService {
  const UnsupportedHealthConnectService();

  @override
  Future<HealthConnectAvailabilityStatus> checkAvailability() async {
    return const HealthConnectAvailabilityStatus(
      availability: HealthConnectAvailability.unavailable,
    );
  }

  @override
  Future<Set<HealthConnectPermission>> getGrantedPermissions() async {
    return const <HealthConnectPermission>{};
  }

  @override
  Future<Set<HealthConnectPermission>> requestPermissions() async {
    return const <HealthConnectPermission>{};
  }

  @override
  Future<bool> openManageAccess() async {
    return false;
  }

  @override
  Future<HealthSnapshot> syncRecentData() {
    throw UnsupportedError('Health Connect is not supported on this platform.');
  }
}
