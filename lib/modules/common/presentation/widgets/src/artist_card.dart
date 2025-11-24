import 'package:flutter/material.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';

class ArtistCard extends StatelessWidget {
  const ArtistCard({super.key, required this.currentArtist});

  final ArtistModel currentArtist;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        ClipOval(child: Image.network(currentArtist.artistImageUrl, width: 100, height: 100)),
        Text(currentArtist.artistName, style: AppTextStyles.text.mediumBold),
      ],
    );
  }
}
