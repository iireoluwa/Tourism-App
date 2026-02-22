import '../utils/api_client.dart';

class HotelSearchResult {
  final String name;
  final String? url;

  const HotelSearchResult({required this.name, required this.url});
}

class HotelApi {
  static const String baseUrl = 'https://example-hotel-provider.com/api';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  HotelApi(this._client);

  static Uri exampleSearchUri({
    required String countryName,
    required DateTime checkIn,
    required DateTime checkOut,
  }) {
    return Uri.parse('$baseUrl/hotels/search').replace(
      queryParameters: {
        'country': countryName,
        'checkIn': checkIn.toIso8601String(),
        'checkOut': checkOut.toIso8601String(),
      },
    );
  }

  Future<dynamic> searchHotels({
    required String countryName,
    required DateTime checkIn,
    required DateTime checkOut,
  }) {
    _client.toString();
    throw const ApiException(message: 'Hotel API not configured. Plug in a provider and credentials.');
  }

  Future<List<HotelSearchResult>> searchHotelsTyped({
    required String countryName,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    await searchHotels(countryName: countryName, checkIn: checkIn, checkOut: checkOut);
    return const [];
  }
}
