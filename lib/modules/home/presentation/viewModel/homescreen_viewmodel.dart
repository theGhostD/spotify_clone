part of '../views/homepage.dart';

class HomescreenViewmodel extends ViewModel {
  HomescreenViewmodel(super.context);

  @override
  void initialize() {
    loadRecentPlayed();
    super.initialize();
  }

  List<RecentTrackModel> recentTrack = [];

  // fetch recentPlayed List
  void loadRecentPlayed() async {
    try {
      final data = await SpotifyClientApi.get(
        'me/top/tracks',
        params: {'limit': '6'},
      );
      if (data != null) {
        recentTrack = [RecentTrackModel(artistName: 'artistName')];
      }
    } catch (e) {
      return;
    }
  }
}
