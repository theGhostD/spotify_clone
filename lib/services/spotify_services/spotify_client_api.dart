import 'dart:convert';

import 'package:spotify_clone/services/spotify_api.dart';
import 'package:http/http.dart' as http;

class SpotifyClientApi {

  // base url
  static const String _baseUrl = 'https://api.spotify.com/v1';

  // get the token
  static String? get _token => SpotifyApi.accessToken;

  // Reusable headers
  static Map<String, String> get _headers => {
    'Authorization': 'Bearer $_token',
    'Content-Type': 'application/json',
  };

  static Future<Map<String, dynamic>?> get(
    String endpoint, {
    Map<String, dynamic>? params,
  }) async {
    final uri = Uri.parse(
      '$_baseUrl$endpoint',
    ).replace(queryParameters: params);

    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      // print("Token expired");
      return null;
    } else {
      return null;
    }
  }
}
