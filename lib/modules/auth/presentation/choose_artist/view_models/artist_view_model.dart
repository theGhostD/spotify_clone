part of '../views/artist_screen.dart';

class ArtistViewModel extends ViewModel {
  ArtistViewModel(super.context);

  late final Future<Map<String, dynamic>?> data = SpotifyClientApi.get(
    '/browse/new-releases',
    params: {'limit': '50'},
  );

  List<ArtistModel> artistList(Map<String, dynamic>? data) {
    final artistList = data!['albums']['items']?.map<ArtistModel>((artistData) {
      Map artistName = artistData['artists'][0] ?? '';
      String artistImageUrl = artistData['images'][0]?['url'] ?? '';
      return ArtistModel(
        artistName: artistName['name'],
        artistImageUrl: artistImageUrl,
        artistId: artistName['id'],
      );
    }).toList();

    return artistList ?? [];
  }

  void toggleArtistStatus(List<ArtistModel> artistList, int index) {
    final updatedArtist = artistList[index].toggleSection();
    artistList[index] = updatedArtist;
    var numberOfselected = artistList
        .where((toElement) => toElement.isSelected)
        .length;
    print(numberOfselected);
    if (numberOfselected == 3) {
      for (int i = 0; i < artistList.length; i++) {
        final artist = artistList[i];
        if (!artist.isSelected) {
          // Only disable non-selected ones
          artistList[i] = artist.copyWith(isdisabled: true);
        }
      }
    }
    if (numberOfselected < 3) {
      for (int i = 0; i < artistList.length; i++) {
        final artist = artistList[i];
        if (!artist.isSelected) {
          // Only disable non-selected ones
          artistList[i] = artist.copyWith(isdisabled: false);
        }
      }
    }
  }
}
