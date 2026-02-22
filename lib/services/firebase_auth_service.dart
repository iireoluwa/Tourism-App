import 'auth_service.dart';

class DisabledAuthService implements AuthService {
  @override
  String? get currentUserId => null;

  @override
  Stream<String?> authStateChanges() => const Stream<String?>.empty();

  @override
  Future<void> signInWithEmail({required String email, required String password}) =>
      Future<void>.error(UnsupportedError('Authentication is disabled'));

  @override
  Future<void> signUpWithEmail({required String email, required String password}) =>
      Future<void>.error(UnsupportedError('Authentication is disabled'));

  @override
  Future<void> signOut() async {}
}
