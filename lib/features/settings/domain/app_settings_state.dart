import 'package:flutter/material.dart';

class AppSettingsState {
  const AppSettingsState({
    this.themeMode = ThemeMode.system,
    this.onboardingCompleted = false,
  });

  final ThemeMode themeMode;
  final bool onboardingCompleted;

  AppSettingsState copyWith({
    ThemeMode? themeMode,
    bool? onboardingCompleted,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}
