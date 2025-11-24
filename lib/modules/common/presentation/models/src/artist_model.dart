class ArtistModel {
  ArtistModel({
    required this.artistName,
    required this.artistImageUrl,
    required this.artistId,
    this.isSelected = false,
    this.isdisabled = false,
  });

  final String artistName;
  final String artistImageUrl;
  final String artistId;
  bool isSelected;
  bool isdisabled;

  ArtistModel copyWith({bool? isSelected, bool? isdisabled}) {
    return ArtistModel(
      artistName: artistName,
      artistImageUrl: artistImageUrl,
      artistId: artistId,
      isSelected: isSelected ?? this.isSelected,
      isdisabled: this.isSelected  ? false : isdisabled ?? this.isdisabled,
    );
  }

  ArtistModel toggleSection() {
    return copyWith(isSelected: !isSelected);
  }
}
