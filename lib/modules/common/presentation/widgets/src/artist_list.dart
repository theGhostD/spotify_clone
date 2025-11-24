import 'package:flutter/material.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';

class ArtistList extends StatelessWidget {
  const ArtistList({super.key, required this.artistList});

  final List<ArtistModel> artistList;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 2 columns
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8, // makes it slightly taller than wide
        ),
        itemCount: artistList.length,
        itemBuilder: (ctx, index) {
          return ArtistCard(currentArtist: artistList[index]);
        },
      ),
    );
  }
}
