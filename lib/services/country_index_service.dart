import '../api/rest_countries_api.dart';
import '../models/country_index_entry.dart';
import 'cache_service.dart';

class CountryIndexService {
  final RestCountriesApi _api;
  final CacheService _cache;

  CountryIndexService({required RestCountriesApi api, required CacheService cache})
      : _api = api,
        _cache = cache;

  Future<List<CountryIndexEntry>> getCountries({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = _cache.getCountryIndex();
      if (cached != null) return cached;
    }

    final fresh = await _api.fetchAllCountries();
    final sorted = [...fresh]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    await _cache.putCountryIndex(sorted);
    return sorted;
  }
}
