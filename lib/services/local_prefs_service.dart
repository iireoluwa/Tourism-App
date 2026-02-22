import 'package:hive/hive.dart';

import '../models/app_user.dart';

class LocalPrefsService {
  final Box _box;

  LocalPrefsService(this._box);

  String _themeKey(String uid) => 'pref:theme:$uid';
  String _onboardingKey(String uid) => 'pref:onboarding:$uid';

  ThemePreference getThemePreference({required String uid}) {
    final raw = _box.get(_themeKey(uid));
    return switch (raw) {
      'light' => ThemePreference.light,
      'dark' => ThemePreference.dark,
      _ => ThemePreference.system,
    };
  }

  Future<void> setThemePreference({required String uid, required ThemePreference pref}) async {
    await _box.put(
      _themeKey(uid),
      switch (pref) {
        ThemePreference.light => 'light',
        ThemePreference.dark => 'dark',
        ThemePreference.system => 'system',
      },
    );
  }

  bool getOnboardingCompleted({required String uid}) {
    final raw = _box.get(_onboardingKey(uid));
    return (raw is bool) ? raw : false;
  }

  Future<void> setOnboardingCompleted({required String uid, required bool completed}) async {
    await _box.put(_onboardingKey(uid), completed);
  }
}
