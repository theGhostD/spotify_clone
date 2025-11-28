import 'dart:async';

import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart' show AppString;
import 'package:spotify_clone/config/routes/routes.dart';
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
  void initState() {
    super.initState();
    _viewModel.initialize();
  }

  void onToggleArtistcard (List<ArtistModel> artistList, int index){
    setState(() {
      _viewModel.toggleArtistStatus(artistList,index);
    });
  }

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
          ValueListenableBuilder(
            valueListenable: _viewModel.isSearchloading,
            builder: (context, isSearch, _) {
              if (isSearch) {
                return const Center(child: CircularProgressIndicator());
              }

              return ValueListenableBuilder(
                valueListenable: _viewModel.artistList,
                builder: (context, artistList, _) {
                  return ArtistList(
                    artistList: artistList,
                    toggleArtistStatus: onToggleArtistcard,
                  );
                },
              );
            },
          ),
        ],
      ),
      floatingActionButton: _viewModel.isBtnVisible
          ? MyButton(
              label: AppString.action.next,
              iscolored: false,
              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.home),
              isSmallBtn: true,
            )
          : null,
    );
  }
}
