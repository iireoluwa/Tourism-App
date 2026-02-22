import '../repositories/user_activity_repository.dart';

class UserActivityController {
  final UserActivityRepository _repo;

  const UserActivityController(this._repo);

  Future<void> markRecentlyViewedCountry({required String uid, required String countryName}) {
    return _repo.markRecentlyViewedCountry(uid: uid, countryName: countryName);
  }

  Future<void> setAiCacheMetadata({required String uid, required String countryName, required DateTime generatedAt}) {
    return _repo.setAiCacheMetadata(uid: uid, countryName: countryName, generatedAt: generatedAt);
  }
}
