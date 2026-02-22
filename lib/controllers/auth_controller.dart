import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/auth_service.dart';

class AuthController extends StateNotifier<AsyncValue<void>> {
  final AuthService _auth;

  AuthController(this._auth) : super(const AsyncData(null));

  Future<void> signUpWithEmail({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _auth.signUpWithEmail(email: email, password: password);
    });
  }

  Future<void> signInWithEmail({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _auth.signInWithEmail(email: email, password: password);
    });
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _auth.signOut();
    });
  }

  String? errorMessage(Object error) {
    return 'Authentication error.';
  }
}
