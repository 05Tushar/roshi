import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_constants.dart';
import '../../domain/app_settings_state.dart';

final appSettingsProvider =
    StateNotifierProvider<AppSettingsController, AppSettingsState>(
  (ref) => AppSettingsController(),
);

class AppSettingsController extends StateNotifier<AppSettingsState> {
  AppSettingsController() : super(const AppSettingsState());

  String get appName => AppConstants.appName;

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
  }

  void completeOnboarding() {
    state = state.copyWith(onboardingCompleted: true);
  }

  void resetOnboarding() {
    state = state.copyWith(onboardingCompleted: false);
  }
}
