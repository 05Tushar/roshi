import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/method_channel_health_connect_service.dart';
import '../domain/services/health_connect_service.dart';

final healthConnectServiceProvider = Provider<HealthConnectService>((ref) {
  if (!kIsWeb && Platform.isAndroid) {
    return MethodChannelHealthConnectService();
  }
  return const UnsupportedHealthConnectService();
});
