import '../utils/api_client.dart';

class WorldBankIndicatorPoint {
  final int? year;
  final num? value;

  const WorldBankIndicatorPoint({required this.year, required this.value});

  factory WorldBankIndicatorPoint.fromJson(Map<String, dynamic> json) {
    final date = json['date'];
    final year = int.tryParse(date?.toString() ?? '');
    final value = json['value'] as num?;
    return WorldBankIndicatorPoint(year: year, value: value);
  }
}

class WorldBankApi {
  static const String baseUrl = 'https://api.worldbank.org/v2';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  WorldBankApi(this._client);

  static Uri exampleIndicatorUri({
    required String countryCode,
    required String indicatorCode,
  }) {
    return Uri.parse('$baseUrl/country/$countryCode/indicator/$indicatorCode').replace(
      queryParameters: {
        'format': 'json',
      },
    );
  }

  Future<dynamic> fetchCountryIndicator({
    required String countryCode,
    required String indicatorCode,
  }) {
    final url = exampleIndicatorUri(countryCode: countryCode, indicatorCode: indicatorCode);
    return _client.getJson(url, headers: defaultHeaders);
  }

  Future<List<WorldBankIndicatorPoint>> fetchCountryIndicatorTyped({
    required String countryCode,
    required String indicatorCode,
  }) async {
    final json = await fetchCountryIndicator(countryCode: countryCode, indicatorCode: indicatorCode);
    if (json is! List || json.length < 2) {
      throw const ApiException(message: 'Unexpected response from World Bank API');
    }

    final data = json[1];
    if (data is! List) return const [];

    return data
        .whereType<Map>()
        .map((m) => WorldBankIndicatorPoint.fromJson(m.cast<String, dynamic>()))
        .toList(growable: false);
  }
}
