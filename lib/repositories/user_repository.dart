import '../models/app_user.dart';

abstract class UserRepository {
  Stream<AppUser?> watchUser({required String uid});

  Future<void> ensureUserExists({required String uid, required String? email});

  Future<void> setThemePreference({required String uid, required ThemePreference preference});

  Future<void> setOnboardingCompleted({required String uid, required bool completed});
}
