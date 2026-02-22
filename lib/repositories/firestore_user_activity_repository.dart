import 'user_activity_repository.dart';

class FirestoreUserActivityRepository implements UserActivityRepository {
  const FirestoreUserActivityRepository();

  @override
  Future<void> markRecentlyViewedCountry({required String uid, required String countryName}) async {
    return;
  }

  @override
  Future<void> setAiCacheMetadata({required String uid, required String countryName, required DateTime generatedAt}) async {
    return;
  }
}
