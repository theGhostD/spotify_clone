import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/config/themes/themes.dart'
    show AppColors, AppTextStyles;

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.iscolored,
    this.assetName,
    this.isSmallBtn,
  });

  final String label;
  final void Function()? onPressed;
  final bool iscolored;
  final String? assetName;
  final bool? isSmallBtn;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: isSmallBtn != null ? 42 : 52,
        minWidth: isSmallBtn != null ? 82 : double.infinity,
      ),

      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: AppColors.buttonBgTertiary,
          backgroundColor: iscolored
              ? AppColors.primary
              : isSmallBtn != null
              ? AppColors.textSecondary
              : AppColors.backgroundPrimary,
          shape: !iscolored && isSmallBtn == null
              ? RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(9999),
                  side: BorderSide(color: AppColors.textSecondary.withValues(alpha: 0.4), width: 0.5),
                )
              : null,
        ),
        child: Row(
          mainAxisAlignment: iscolored || isSmallBtn != null
              ? MainAxisAlignment.center
              : MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: isSmallBtn != null
              ? MainAxisSize.min
              : MainAxisSize.max,
          children: [
            if (!iscolored && assetName != null && isSmallBtn == null)
              SvgPicture.asset(
                assetName!,
                width: 24,
                height: 24,
                fit: BoxFit.cover,
              ),

            Text(
              label,
              style: AppTextStyles.text.mediumBold.copyWith(
                color: !iscolored && isSmallBtn == null ? AppColors.textSecondary :  AppColors.textTertiary,
                // fontSize: 14
              ),
            ),
            SizedBox(),
          ],
        ),
      ),
    );
  }
}
