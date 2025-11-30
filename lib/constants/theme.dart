import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.zenWhite,
      fontFamily: GoogleFonts.poppins().fontFamily,
      textTheme: TextTheme(
        bodyLarge: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          color: AppColors.zenTextDark,
        ),
        bodyMedium: GoogleFonts.poppins(
          fontWeight: FontWeight.w300,
          color: AppColors.zenText,
        ),
        bodySmall: GoogleFonts.poppins(
          fontWeight: FontWeight.w300,
          fontSize: 14,
          color: AppColors.zenText,
        ),
        titleLarge: GoogleFonts.caveat(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: AppColors.zenTextDark,
        ),
      ),
      useMaterial3: true,
    );
  }
}
