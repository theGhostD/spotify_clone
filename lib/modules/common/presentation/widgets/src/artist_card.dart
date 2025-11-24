import 'package:flutter/material.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ArtistCard extends StatelessWidget {
  const ArtistCard({
    super.key,
    required this.currentArtist,
    required this.onTap,
  });

  final ArtistModel currentArtist;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: currentArtist.isdisabled ? null : onTap,
      child: Stack(
        children: [
          Column(
            spacing: 8,
            children: [
              ClipOval(
                child: CachedNetworkImage(
                  imageUrl: currentArtist.artistImageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => const CircularProgressIndicator(),
                  errorWidget: (_, __, ___) => const Icon(Icons.error),
                ),
              ),
              Text(
                currentArtist.artistName,
                style: AppTextStyles.text.mediumBold.copyWith(
                  color: currentArtist.isdisabled
                      ? AppColors.backgroundSecondary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          if (currentArtist.isSelected)
            Positioned(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(80),
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 16),
              ),
            ),

          if (currentArtist.isdisabled)
            Positioned(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.backgroundSecondaryDisabled.withValues(
                    alpha: 0.9,
                  ),
                  borderRadius: BorderRadius.circular(80),
                ),
                // child: const Icon(Icons.dangerous, color: Colors.red, size: 30),
              ),
            ),
        ],
      ),
    );
  }
}
