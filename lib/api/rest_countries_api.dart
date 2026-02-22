import '../models/country_index_entry.dart';
import '../utils/api_client.dart';

class RestCountriesApi {
  static const String baseUrl = 'https://restcountries.com/v3.1';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  RestCountriesApi(this._client);

  static Uri exampleAllCountriesUri() {
    return Uri.parse('$baseUrl/all?fields=name,cca3,continents,flags');
  }

  Future<List<CountryIndexEntry>> fetchAllCountries() async {
    final url = exampleAllCountriesUri();
    final json = await _client.getJson(url, headers: defaultHeaders);
    if (json is! List) {
      throw const ApiException(message: 'Unexpected response from REST Countries API');
    }

    return json
        .whereType<Map>()
        .map((m) => m.cast<String, dynamic>())
        .map((m) {
          final nameMap = (m['name'] as Map?)?.cast<String, dynamic>();
          final common = (nameMap?['common'] as String?) ?? '';
          final cca3 = (m['cca3'] as String?) ?? common.toLowerCase().trim();
          final continents = ((m['continents'] as List?) ?? const []).map((e) => e.toString()).toList(growable: false);
          final continent = continents.isEmpty ? null : continents.first.trim();
          final flags = (m['flags'] as Map?)?.cast<String, dynamic>();
          final flagUrl = (flags?['png'] as String?) ?? (flags?['svg'] as String?);

          return CountryIndexEntry(
            id: cca3,
            name: common,
            flagUrl: flagUrl,
            continent: (continent == null || continent.isEmpty) ? null : continent,
          );
        })
        .where((c) => c.name.trim().isNotEmpty)
        .toList(growable: false);
  }
}
