import 'package:flutter/material.dart';

enum ThemePreference {
  system,
  light,
  dark,
}

ThemeMode themeModeFromPreference(ThemePreference pref) {
  switch (pref) {
    case ThemePreference.light:
      return ThemeMode.light;
    case ThemePreference.dark:
      return ThemeMode.dark;
    case ThemePreference.system:
      return ThemeMode.system;
  }
}

ThemePreference preferenceFromThemeMode(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.light:
      return ThemePreference.light;
    case ThemeMode.dark:
      return ThemePreference.dark;
    case ThemeMode.system:
      return ThemePreference.system;
  }
}

class AppUser {
  final String uid;
  final String? email;
  final ThemePreference themePreference;
  final bool onboardingCompleted;

  const AppUser({
    required this.uid,
    required this.email,
    required this.themePreference,
    required this.onboardingCompleted,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    final rawTheme = json['themePreference'];
    final theme = switch (rawTheme) {
      'light' => ThemePreference.light,
      'dark' => ThemePreference.dark,
      _ => ThemePreference.system,
    };

    return AppUser(
      uid: (json['uid'] as String?) ?? '',
      email: json['email'] as String?,
      themePreference: theme,
      onboardingCompleted: (json['onboardingCompleted'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'themePreference': switch (themePreference) {
        ThemePreference.light => 'light',
        ThemePreference.dark => 'dark',
        ThemePreference.system => 'system',
      },
      'onboardingCompleted': onboardingCompleted,
    };
  }

  AppUser copyWith({
    String? uid,
    String? email,
    ThemePreference? themePreference,
    bool? onboardingCompleted,
  }) {
    return AppUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      themePreference: themePreference ?? this.themePreference,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}
