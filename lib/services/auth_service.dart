abstract class AuthService {
  String? get currentUserId;

  Stream<String?> authStateChanges();

  Future<void> signUpWithEmail({required String email, required String password});

  Future<void> signInWithEmail({required String email, required String password});

  Future<void> signOut();
}
