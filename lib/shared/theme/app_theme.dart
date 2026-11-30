import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.light().textTheme,
    ).apply(bodyColor: AppColors.lightText, displayColor: AppColors.lightText);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        secondary: AppColors.lightAccent,
        surface: AppColors.lightSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightText,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.lightText,
          ),
        ),
        displayMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.lightText,
          ),
        ),
        displaySmall: GoogleFonts.inter(
          textStyle: baseTextTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.lightText,
          ),
        ),
        headlineLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.lightText,
          ),
        ),
        headlineMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.lightText,
          ),
        ),
        headlineSmall: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.lightText,
          ),
        ),
        titleLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.lightText,
          ),
        ),
        titleMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.lightText,
          ),
        ),
        titleSmall: GoogleFonts.inter(
          textStyle: baseTextTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.lightText,
          ),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.lightText,
        elevation: 0,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
      ),
    );
  }

  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: AppColors.darkText, displayColor: AppColors.darkText);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        secondary: AppColors.darkAccent,
        surface: AppColors.darkSurface,
        onPrimary: AppColors.darkBackground,
        onSecondary: AppColors.darkBackground,
        onSurface: AppColors.darkText,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.displayLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        displayMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        displaySmall: GoogleFonts.inter(
          textStyle: baseTextTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        headlineLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        headlineMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
        headlineSmall: GoogleFonts.inter(
          textStyle: baseTextTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
        titleLarge: GoogleFonts.inter(
          textStyle: baseTextTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        titleMedium: GoogleFonts.inter(
          textStyle: baseTextTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
        titleSmall: GoogleFonts.inter(
          textStyle: baseTextTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkText,
        elevation: 0,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
      ),
    );
  }
}
