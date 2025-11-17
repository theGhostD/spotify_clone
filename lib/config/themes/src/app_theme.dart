import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spotify_clone/config/themes/src/app_colors.dart';

abstract class AppTheme {
  static final primary = ThemeData(
    textTheme: GoogleFonts.interTextTheme(),
    scaffoldBackgroundColor: AppColors.backgroundPrimary,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundPrimary,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColors.backgroundSecondary,
    ),
  );
}
