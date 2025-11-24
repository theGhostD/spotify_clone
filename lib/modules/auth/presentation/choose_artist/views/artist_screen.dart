import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart' show AppString;
import 'package:spotify_clone/config/themes/src/text_styles/app_text_styles.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
import 'package:spotify_clone/services/spotify_services/spotify_client_api.dart';

part '../view_models/artist_view_model.dart';

class ArtistScreen extends StatefulWidget {
  const ArtistScreen({super.key});

  @override
  State<ArtistScreen> createState() => _ArtistScreenState();
}

class _ArtistScreenState extends State<ArtistScreen> {
  late final _viewModel = ArtistViewModel(context);

  @override
  Widget build(BuildContext context) {
    return PaddedScaffold(
      appBar: AppBar(
        title: Text(
          AppString.uiString.chooseArtist,
          style: AppTextStyles.text.lgBold,
        ),
      ),

      body: Column(
        children: [
          // search bar

          // future builder
          FutureBuilder(
            future: _viewModel.data,
            builder: (BuildContext ctx, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              if (snapshot.hasData) {
                print(snapshot.data!['albums']);
                print(snapshot.data!['albums']['items'].length);


                final artistList = snapshot.data!['albums']['items']?.map<ArtistModel>((
                  artistData,
                ) {
                  Map artistName = artistData['artists'][0];
                  String artistImageUrl = artistData['images'][0]?['url'];
                  return ArtistModel(
                    artistName: artistName['name'],
                    artistImageUrl: artistImageUrl,
                    artistId: artistName['id'],
                  );
                }).toList();
                return ArtistList(artistList: artistList);
              }
              return Expanded(
                child: Center(child: CircularProgressIndicator()),
              );
            },
          ),
        ],
      ),
    );
  }
}
