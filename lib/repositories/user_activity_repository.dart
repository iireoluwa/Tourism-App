abstract class UserActivityRepository {
  Future<void> markRecentlyViewedCountry({required String uid, required String countryName});

  Future<void> setAiCacheMetadata({required String uid, required String countryName, required DateTime generatedAt});
}
