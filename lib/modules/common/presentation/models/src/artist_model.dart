class ArtistModel {
  ArtistModel({

    required this.artistName,
    required this.artistImageUrl,
    required this.artistId,
    this.isSelected = false,
  });

  final String artistName;
  final String artistImageUrl;
  final String artistId;

  bool isSelected;

  ArtistModel copyWith({bool? isSelected}) {
    return ArtistModel(
      artistName: artistName,
      artistImageUrl: artistImageUrl,
      artistId: artistId,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  ArtistModel toggleSection() {
    return copyWith(isSelected: !isSelected);
  }
}
