import '../utils/api_client.dart';

class ImmigrationPolicySummary {
  final String title;
  final String? body;

  const ImmigrationPolicySummary({required this.title, required this.body});
}

class ImmigrationPolicyApi {
  static const String baseUrl = 'https://example-immigration-provider.com/api';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  ImmigrationPolicyApi(this._client);

  static Uri examplePoliciesUri({required String countryName}) {
    return Uri.parse('$baseUrl/policies').replace(
      queryParameters: {
        'country': countryName,
      },
    );
  }

  Future<dynamic> fetchPolicies({required String countryName}) {
    _client.toString();
    throw const ApiException(message: 'Immigration policy API not configured. Plug in a provider and credentials.');
  }

  Future<List<ImmigrationPolicySummary>> fetchPoliciesTyped({required String countryName}) async {
    await fetchPolicies(countryName: countryName);
    return const [];
  }
}
