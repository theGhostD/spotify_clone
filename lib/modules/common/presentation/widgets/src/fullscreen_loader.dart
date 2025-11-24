import 'package:flutter/material.dart';

import 'package:spotify_clone/config/themes/themes.dart' show AppColors, AppTextStyles;



class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(                     // ← add this
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                strokeWidth: 5,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
              ),
              SizedBox(height: 16),

            ],
          ),
        ),
      ),
    );
  }
}