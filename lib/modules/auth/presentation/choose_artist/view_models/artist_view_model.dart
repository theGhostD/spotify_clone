part of '../views/artist_screen.dart';

class ArtistViewModel extends ViewModel {
  final ValueNotifier<String> searchQuery = ValueNotifier<String>('');
  ArtistViewModel(super.context) {
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });
  }

  late final Future<Map<String, dynamic>?> data = SpotifyClientApi.get(
    '/browse/new-releases',
    params: {'limit': '50'},
  );

    late final Future<Map<String, dynamic>?> searchData = SpotifyClientApi.get(
    '/search',
    params: {'limit': '50'},
  );
  final searchController = TextEditingController();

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

  @override
  void dispose() {
    searchController.dispose();
    searchQuery.dispose();
    super.dispose();
  }
}


