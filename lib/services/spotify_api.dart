import 'package:http/http.dart' as http;
import 'dart:convert';

class SpotifyApi {
  static const String clientId = "f5068b5166b646d194a099e4eb2c3d24";
  static const String clientSecret = "bef1afdbd2064c5bbcfc07580abb3eb4";
  static const String redirectUri = "spotifyclone://callback";

  static String? accessToken;

  static String get loginUrl =>
      "https://accounts.spotify.com/authorize?client_id=$clientId"
      "&response_type=code"
      "&redirect_uri=$redirectUri"
      "&scope=user-read-private user-read-email streaming user-read-playback-state user-modify-playback-state user-read-recently-played"
      "&show_dialog=false";

  // Returns true if we have a valid token
  static bool get isLoggedIn => accessToken != null;

  static Future<bool> exchangeCodeForToken(String code) async {
    final response = await http.post(
      Uri.parse("https://accounts.spotify.com/api/token"),
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {
        "grant_type": "authorization_code",
        "code": code,
        "redirect_uri": redirectUri,
        "client_id": clientId,
        "client_secret": clientSecret,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      accessToken = data["access_token"];

      return true;
    } else {
      return false;
    }
  }

  // Call this when the user wants to log out
  static void logout() {
    accessToken = null;
  }
}
