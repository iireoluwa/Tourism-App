import '../utils/api_client.dart';

class GoogleGeocodeResult {
  final String formattedAddress;

  const GoogleGeocodeResult({required this.formattedAddress});

  factory GoogleGeocodeResult.fromJson(Map<String, dynamic> json) {
    return GoogleGeocodeResult(formattedAddress: (json['formatted_address'] as String?) ?? '');
  }
}

class GoogleMapsApi {
  static const String baseUrl = 'https://maps.googleapis.com/maps/api';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  GoogleMapsApi(this._client);

  static Uri exampleGeocodeUri({required String address, required String apiKey}) {
    return Uri.parse('$baseUrl/geocode/json').replace(
      queryParameters: {
        'address': address,
        'key': apiKey,
      },
    );
  }

  Future<dynamic> geocode({required String address, required String apiKey}) {
    final url = exampleGeocodeUri(address: address, apiKey: apiKey);
    return _client.getJson(url, headers: defaultHeaders);
  }

  Future<List<GoogleGeocodeResult>> geocodeTyped({required String address, required String apiKey}) async {
    final json = await geocode(address: address, apiKey: apiKey);
    if (json is! Map) {
      throw const ApiException(message: 'Unexpected response from Google Geocoding API');
    }

    final results = (json['results'] as List?) ?? const [];
    return results
        .whereType<Map>()
        .map((m) => GoogleGeocodeResult.fromJson(m.cast<String, dynamic>()))
        .toList(growable: false);
  }
}
