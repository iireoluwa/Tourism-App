import '../utils/api_client.dart';

class WikipediaExtract {
  final String title;
  final String extract;

  const WikipediaExtract({required this.title, required this.extract});
}

class WikipediaApi {
  static const String baseUrl = 'https://en.wikipedia.org/w/api.php';

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  final ApiClient _client;

  WikipediaApi(this._client);

  static Uri exampleSummaryUri(String title) {
    return Uri.parse(baseUrl).replace(
      queryParameters: {
        'action': 'query',
        'format': 'json',
        'prop': 'extracts',
        'exintro': '1',
        'explaintext': '1',
        'titles': title,
        'redirects': '1',
      },
    );
  }

  Future<Map<String, dynamic>> fetchSummary({required String title}) async {
    final url = exampleSummaryUri(title);

    final json = await _client.getJson(url, headers: defaultHeaders);
    if (json is Map) return json.cast<String, dynamic>();
    throw const ApiException(message: 'Unexpected response from Wikipedia API');
  }

  Future<WikipediaExtract> fetchIntroExtract({required String title}) async {
    final json = await fetchSummary(title: title);

    final query = (json['query'] as Map?)?.cast<String, dynamic>();
    final pages = (query?['pages'] as Map?)?.cast<String, dynamic>();
    if (pages == null || pages.isEmpty) {
      throw const ApiException(message: 'Wikipedia response missing pages');
    }

    final first = pages.values.first;
    if (first is! Map) {
      throw const ApiException(message: 'Wikipedia page entry is invalid');
    }
    final page = first.cast<String, dynamic>();
    final extract = (page['extract'] as String?) ?? '';
    final resolvedTitle = (page['title'] as String?) ?? title;

    return WikipediaExtract(title: resolvedTitle, extract: extract);
  }
}
