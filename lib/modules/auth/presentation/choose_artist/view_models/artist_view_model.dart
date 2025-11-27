part of '../views/artist_screen.dart';

class ArtistViewModel extends ViewModel {
  ArtistViewModel(super.context);

  final ValueNotifier<String> searchQuery = ValueNotifier<String>('');
  final ValueNotifier<List<ArtistModel>> artistList =
      ValueNotifier<List<ArtistModel>>([]);
  final ValueNotifier<bool> isSearchloading = ValueNotifier<bool>(false);
  @override
  void initialize() {
    _loadDefaultArtists();
    // searchQuery.addListener(() {
    //   final query = searchQuery.value.trim();
    //   fetchArtistResult(query);
    // });

    searchController.addListener(() {
      final query = searchController.text.trim();
      fetchArtistResult(query);
    });
    super.initialize();
  }

  final searchController = TextEditingController();
  Timer? _debounceTimer;

  Future<void> fetchArtistResult(String query) async {
    isSearchloading.value = query.isNotEmpty;
    _debounceTimer?.cancel();
    if (query.isEmpty) {
      _loadDefaultArtists();

      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _performSearch(query);
    });
  }

  Future<void> _performSearch(String query) async {
    isSearchloading.value = true;
    try {
      Map<String, dynamic>? fetchSearchResult = await SpotifyClientApi.get(
        '/search',
        params: {'limit': '2', 'type': 'artist', 'q': query},
      );
      if (fetchSearchResult != null) {
        final List<ArtistModel> newArtistList =
            fetchSearchResult['artists']['items'].map<ArtistModel>((
              artistData,
            ) {
              // Map artistName = artistData['name'] ?? '';
              String artistImageUrl = artistData['images'][0]?['url'] ?? '';
              return ArtistModel(
                artistName: artistData['name'],
                artistImageUrl: artistImageUrl,
                artistId: artistData['id'],
              );
            }).toList();

        artistList.value = newArtistList;
      }
    } catch (e) {
      // artistList.value = getDefaultArtistList(data);
    } finally {
      isSearchloading.value = false;
    }
  }

  // load default artist
  Future<void> _loadDefaultArtists() async {
    isSearchloading.value = true;
    try {
      final data = await SpotifyClientApi.get(
        '/browse/new-releases',
        params: {'limit': '50'},
      );
      if (data != null) {
        artistList.value = _parseArtistsFromNewReleases(data);
      }
    } catch (e) {
      artistList.value = [];
    } finally {
      isSearchloading.value = false;
    }
  }

  List<ArtistModel> _parseArtistsFromNewReleases(Map<String, dynamic>? data) {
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
    artistList.dispose();
    isSearchloading.dispose();
    _debounceTimer?.cancel();

    super.dispose();
  }
}
