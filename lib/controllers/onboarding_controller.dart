import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/user_repository.dart';
import '../services/local_prefs_service.dart';

class OnboardingController extends StateNotifier<AsyncValue<bool>> {
  final LocalPrefsService _local;
  final UserRepository _users;

  OnboardingController({required LocalPrefsService local, required UserRepository users})
      : _local = local,
        _users = users,
        super(const AsyncLoading());

  Future<void> loadForUser({required String uid, bool? remoteCompleted}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final localCompleted = _local.getOnboardingCompleted(uid: uid);
      return remoteCompleted ?? localCompleted;
    });
  }

  Future<void> complete({required String uid}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _local.setOnboardingCompleted(uid: uid, completed: true);
      await _users.setOnboardingCompleted(uid: uid, completed: true);
      return true;
    });
  }
}
