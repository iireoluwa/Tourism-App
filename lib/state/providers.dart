import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:hive/hive.dart';

import '../api/rest_countries_api.dart';
import '../controllers/onboarding_controller.dart';
import '../controllers/theme_controller.dart';
import '../controllers/user_activity_controller.dart';
import '../models/app_user.dart';
import '../models/country_details.dart';
import '../models/country_index_entry.dart';
import '../models/country_story.dart';
import '../models/media_item.dart';
import '../repositories/country_repository.dart';
import '../repositories/user_activity_repository.dart';
import '../repositories/user_repository.dart';
import '../services/ai_service.dart';
import '../services/cache_service.dart';
import '../services/country_index_service.dart';
import '../services/location_service.dart';
import '../services/local_prefs_service.dart';
import '../services/media_service.dart';
import '../services/mock_ai_service.dart';
import '../services/tts_controller.dart';
import '../utils/api_client.dart';
import '../utils/country_key.dart';

class _NoopCountryRepository implements CountryRepository {
  @override
  Future<CountryDetails?> getCountryDetails({required String countryKey}) async => null;

  @override
  Stream<CountryDetails?> watchCountryDetails({required String countryKey}) => Stream.value(null);
}

class _NoopUserRepository implements UserRepository {
  @override
  Stream<AppUser?> watchUser({required String uid}) => Stream.value(null);

  @override
  Future<void> ensureUserExists({required String uid, required String? email}) async {}

  @override
  Future<void> setThemePreference({required String uid, required ThemePreference preference}) async {}

  @override
  Future<void> setOnboardingCompleted({required String uid, required bool completed}) async {}
}

class _NoopUserActivityRepository implements UserActivityRepository {
  @override
  Future<void> markRecentlyViewedCountry({required String uid, required String countryName}) async {}

  @override
  Future<void> setAiCacheMetadata({required String uid, required String countryName, required DateTime generatedAt}) async {}
}

final localUidProvider = Provider<String>((ref) => 'local');

final hiveBoxProvider = Provider<Box>((ref) => Hive.box('tour_cache'));

final cacheServiceProvider = Provider<CacheService>((ref) {
  final box = ref.watch(hiveBoxProvider);
  return CacheService(box);
});

final aiServiceProvider = Provider<AiService>((ref) => MockAiService());

final locationServiceProvider = Provider<LocationService>((ref) => LocationService());

final mediaServiceProvider = Provider<MediaService>((ref) => MediaService());

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final restCountriesApiProvider = Provider<RestCountriesApi>((ref) {
  final client = ref.watch(apiClientProvider);
  return RestCountriesApi(client);
});

final countryIndexServiceProvider = Provider<CountryIndexService>((ref) {
  final api = ref.watch(restCountriesApiProvider);
  final cache = ref.watch(cacheServiceProvider);
  return CountryIndexService(api: api, cache: cache);
});

final countryIndexProvider = FutureProvider<List<CountryIndexEntry>>((ref) async {
  final service = ref.watch(countryIndexServiceProvider);
  return service.getCountries();
});

final countryRepositoryProvider = Provider<CountryRepository>((ref) {
  return _NoopCountryRepository();
});

final countryDetailsProvider = StreamProvider.family<CountryDetails?, String>((ref, countryName) {
  final repo = ref.watch(countryRepositoryProvider);
  return repo.watchCountryDetails(countryKey: countryKeyFromName(countryName));
});

final countryStoryProvider = FutureProvider.family<CountryStory, String>((ref, countryName) async {
  final cache = ref.watch(cacheServiceProvider);
  final cached = cache.getCountryStory(countryName);
  if (cached != null) return cached;

  final ai = ref.watch(aiServiceProvider);
  final story = await ai.generateCountryStory(countryName: countryName);
  await cache.putCountryStory(story);

  return story;
});

final mediaProvider = FutureProvider.family<List<MediaItem>, String>((ref, countryName) {
  final media = ref.watch(mediaServiceProvider);
  return media.getMedia(countryName: countryName);
});

final flutterTtsProvider = Provider<FlutterTts>((ref) => FlutterTts());

final ttsControllerProvider = StateNotifierProvider<TtsController, TtsState>((ref) {
  final tts = ref.watch(flutterTtsProvider);
  return TtsController(tts);
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return _NoopUserRepository();
});

final userActivityRepositoryProvider = Provider<UserActivityRepository>((ref) {
  return _NoopUserActivityRepository();
});

final userActivityControllerProvider = Provider<UserActivityController>((ref) {
  final repo = ref.watch(userActivityRepositoryProvider);
  return UserActivityController(repo);
});

final localPrefsServiceProvider = Provider<LocalPrefsService>((ref) {
  final box = ref.watch(hiveBoxProvider);
  return LocalPrefsService(box);
});

final themeControllerProvider = StateNotifierProvider<ThemeController, ThemeMode>((ref) {
  final local = ref.watch(localPrefsServiceProvider);
  final users = ref.watch(userRepositoryProvider);
  return ThemeController(local: local, users: users);
});

final themeModeProvider = Provider<ThemeMode>((ref) => ref.watch(themeControllerProvider));

final onboardingControllerProvider = StateNotifierProvider<OnboardingController, AsyncValue<bool>>((ref) {
  final local = ref.watch(localPrefsServiceProvider);
  final users = ref.watch(userRepositoryProvider);
  return OnboardingController(local: local, users: users);
});

final themeSyncProvider = Provider<void>((ref) {
  final uid = ref.watch(localUidProvider);
  final controller = ref.read(themeControllerProvider.notifier);
  controller.loadForUser(uid: uid);
});
