import 'dart:convert';

import 'package:hive/hive.dart';

import '../models/country_index_entry.dart';
import '../models/country_story.dart';

class CacheService {
  final Box _box;

  CacheService(this._box);

  String _keyForCountryStory(String countryName) => 'story:${countryName.toLowerCase().trim()}';
  bool _isStoryKey(Object? key) => key is String && key.startsWith('story:');

  static const String _countryIndexKey = 'country_index:v1';

  CountryStory? getCountryStory(String countryName) {
    final raw = _box.get(_keyForCountryStory(countryName));
    if (raw is String && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return CountryStory.fromJson(decoded);
      }
      if (decoded is Map) {
        return CountryStory.fromJson(decoded.cast<String, dynamic>());
      }
    }
    return null;
  }

  Future<void> putCountryStory(CountryStory story) async {
    await _box.put(_keyForCountryStory(story.countryName), jsonEncode(story.toJson()));
  }

  List<CountryIndexEntry>? getCountryIndex() {
    final raw = _box.get(_countryIndexKey);
    if (raw is! String || raw.isEmpty) return null;

    final decoded = jsonDecode(raw);
    if (decoded is! List) return null;

    return decoded
        .whereType<Map>()
        .map((m) => CountryIndexEntry.fromJson(m.cast<String, dynamic>()))
        .toList(growable: false);
  }

  Future<void> putCountryIndex(List<CountryIndexEntry> countries) async {
    final json = countries.map((c) => c.toJson()).toList(growable: false);
    await _box.put(_countryIndexKey, jsonEncode(json));
  }

  Future<void> clearStoryCache() async {
    final keys = _box.keys.where(_isStoryKey).toList(growable: false);
    if (keys.isEmpty) return;
    await _box.deleteAll(keys);
  }

  Future<void> clearCountryIndexCache() async {
    await _box.delete(_countryIndexKey);
  }
}
