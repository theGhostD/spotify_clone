import 'package:flutter/material.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';

class ArtistList extends StatefulWidget {
  const ArtistList({
    super.key,
    required this.artistList,
    required this.toggleArtistStatus,
  });

  final List<ArtistModel> artistList;
  final void Function(List<ArtistModel> artistList, int index)
  toggleArtistStatus;

  @override
  State<ArtistList> createState() => _ArtistListState();
}

class _ArtistListState extends State<ArtistList> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: widget.artistList.length,
        itemBuilder: (ctx, index) {
          return ArtistCard(
            currentArtist: widget.artistList[index],
            onTap: () {
              setState(() {
                widget.toggleArtistStatus(widget.artistList, index);
              });
            },
          );
        },
      ),
    );
  }
}
