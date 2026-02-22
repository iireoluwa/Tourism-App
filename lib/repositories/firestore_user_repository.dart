import '../models/app_user.dart';
import 'user_repository.dart';

class FirestoreUserRepository implements UserRepository {
  const FirestoreUserRepository();

  @override
  Stream<AppUser?> watchUser({required String uid}) {
    return Stream.value(null);
  }

  @override
  Future<void> ensureUserExists({required String uid, required String? email}) async {
    return;
  }

  @override
  Future<void> setOnboardingCompleted({required String uid, required bool completed}) async {
    return;
  }

  @override
  Future<void> setThemePreference({required String uid, required ThemePreference preference}) async {
    return;
  }
}
