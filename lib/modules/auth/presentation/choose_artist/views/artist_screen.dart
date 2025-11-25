import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart' show AppString;
import 'package:spotify_clone/config/themes/src/text_styles/app_text_styles.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/src/search_input.dart';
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
        spacing: 20,
        children: [
          // search bar
          SearchInput(controller: _viewModel.searchController),
          // future builder
          FutureBuilder(
            future: _viewModel.data,
            builder: (BuildContext ctx, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              if (snapshot.hasData) {
                // final rawArtists = _viewModel.artistList(snapshot.data!);
                return (ValueListenableBuilder(
                  valueListenable: _viewModel.searchQuery,
                  builder: (context, query, _) {
                    print('query :  $query');
                    return ArtistList(
                      artistList: _viewModel.artistList(snapshot.data!),
                      toggleArtistStatus: _viewModel.toggleArtistStatus,
                    );
                  },
                ));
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
