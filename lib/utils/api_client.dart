import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  const ApiException({required this.message, this.statusCode});

  @override
  String toString() {
    final code = statusCode;
    if (code == null) return 'ApiException: $message';
    return 'ApiException($code): $message';
  }
}

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> getJson(
    Uri url, {
    Map<String, String>? headers,
  }) async {
    http.Response res;
    try {
      res = await _client.get(url, headers: headers);
    } catch (e) {
      throw ApiException(message: 'Network error: $e');
    }

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw ApiException(statusCode: res.statusCode, message: res.body.isEmpty ? 'Request failed' : res.body);
    }

    if (res.body.isEmpty) return null;
    try {
      return jsonDecode(res.body);
    } catch (e) {
      throw ApiException(message: 'Invalid JSON response: $e');
    }
  }
}
