import '../utils/api_client.dart';

class OpenTripMapPlace {
  final String xid;
  final String name;
  final String? kinds;

  const OpenTripMapPlace({required this.xid, required this.name, required this.kinds});

  factory OpenTripMapPlace.fromJson(Map<String, dynamic> json) {
    return OpenTripMapPlace(
      xid: (json['xid'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      kinds: json['kinds'] as String?,
    );
  }
}

class OpenTripMapApi {
  static const String baseUrl = 'https://api.opentripmap.com/0.1/en/places';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  OpenTripMapApi(this._client);

  static Uri exampleRadiusUri({
    required double lat,
    required double lon,
    required int radiusMeters,
    required String apiKey,
  }) {
    return Uri.parse('$baseUrl/radius').replace(
      queryParameters: {
        'lat': lat.toString(),
        'lon': lon.toString(),
        'radius': radiusMeters.toString(),
        'apikey': apiKey,
        'format': 'json',
      },
    );
  }

  Future<dynamic> fetchPlacesByRadius({
    required double lat,
    required double lon,
    required int radiusMeters,
    required String apiKey,
  }) {
    final url = exampleRadiusUri(lat: lat, lon: lon, radiusMeters: radiusMeters, apiKey: apiKey);
    return _client.getJson(url, headers: defaultHeaders);
  }

  Future<List<OpenTripMapPlace>> fetchPlacesByRadiusTyped({
    required double lat,
    required double lon,
    required int radiusMeters,
    required String apiKey,
  }) async {
    final json = await fetchPlacesByRadius(lat: lat, lon: lon, radiusMeters: radiusMeters, apiKey: apiKey);
    if (json is! List) {
      throw const ApiException(message: 'Unexpected response from OpenTripMap API');
    }
    return json
        .whereType<Map>()
        .map((m) => OpenTripMapPlace.fromJson(m.cast<String, dynamic>()))
        .where((p) => p.xid.trim().isNotEmpty)
        .toList(growable: false);
  }
}
