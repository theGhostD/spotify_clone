part of '../views/artist_screen.dart';

class ArtistViewModel extends ViewModel {
  ArtistViewModel(super.context);

  late final Future<Map<String, dynamic>?> data = SpotifyClientApi.get(
    '/browse/new-releases',
    params: {'limit': '50'},
  );
}
