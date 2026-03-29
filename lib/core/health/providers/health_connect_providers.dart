import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/providers/repository_providers.dart';
import '../data/drift_health_snapshot_store.dart';
import '../data/method_channel_health_connect_service.dart';
import '../domain/services/health_snapshot_store.dart';
import '../domain/services/health_summary_aggregation_service.dart';
import '../domain/services/health_connect_service.dart';

final healthConnectServiceProvider = Provider<HealthConnectService>((ref) {
  if (!kIsWeb && Platform.isAndroid) {
    return MethodChannelHealthConnectService();
  }
  return const UnsupportedHealthConnectService();
});

final healthSnapshotStoreProvider = Provider<HealthSnapshotStore>((ref) {
  return DriftHealthSnapshotStore(
    repository: ref.watch(healthSummaryRepositoryProvider),
    uuid: const Uuid(),
  );
});

final healthSummaryAggregationServiceProvider =
    Provider<HealthSummaryAggregationService>((ref) {
  return const HealthSummaryAggregationService();
});
