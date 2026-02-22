import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_user.dart';
import '../repositories/user_repository.dart';
import '../services/local_prefs_service.dart';

class ThemeController extends StateNotifier<ThemeMode> {
  final LocalPrefsService _local;
  final UserRepository _users;

  ThemeController({required LocalPrefsService local, required UserRepository users})
      : _local = local,
        _users = users,
        super(ThemeMode.system);

  Future<void> loadForUser({required String uid, ThemePreference? remote}) async {
    final localPref = _local.getThemePreference(uid: uid);
    final resolved = remote ?? localPref;
    state = themeModeFromPreference(resolved);
  }

  Future<void> setForUser({required String uid, required ThemePreference preference}) async {
    state = themeModeFromPreference(preference);
    await _local.setThemePreference(uid: uid, pref: preference);
    await _users.setThemePreference(uid: uid, preference: preference);
  }

  void resetSignedOut() {
    state = ThemeMode.system;
  }
}
