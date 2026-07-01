import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized design tokens for AuthCheck.
/// Dark, high-contrast "security console" aesthetic with a single
/// verified-green accent and a suspicious-red accent for danger states.
class AppColors {
  AppColors._();

  static const Color bg = Color(0xFF060B09);          // near-black base
  static const Color bgElevated = Color(0xFF0D1512);   // card / sheet surface
  static const Color bgElevated2 = Color(0xFF121C18);  // nested surface
  static const Color border = Color(0xFF1E2B26);
  static const Color borderSubtle = Color(0xFF152019);

  static const Color textPrimary = Color(0xFFF3F7F5);
  static const Color textSecondary = Color(0xFFA9BDB4);
  static const Color textTertiary = Color(0xFF6E837A);

  static const Color green = Color(0xFF17E88F);
  static const Color greenDim = Color(0xFF0FA36A);
  static const Color greenSurface = Color(0xFF0C1F17);
  static const Color greenBorder = Color(0xFF1D5A3F);

  static const Color red = Color(0xFFFF4D4F);
  static const Color redDim = Color(0xFFC93638);
  static const Color redSurface = Color(0xFF230F10);
  static const Color redBorder = Color(0xFF5A1E1F);

  static const Color amber = Color(0xFFFFB020);

  static const LinearGradient scrimGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xCC060B09), Color(0x00060B09), Color(0xCC060B09)],
    stops: [0.0, 0.4, 1.0],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    final base = ThemeData.dark();
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.green,
        secondary: AppColors.green,
        surface: AppColors.bgElevated,
        error: AppColors.red,
      ),
      textTheme: textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      dividerColor: AppColors.border,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: GoogleFonts.inter(
          color: AppColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.green,
          foregroundColor: const Color(0xFF06140F),
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.border),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

/// Reusable spacing scale.
class Gaps {
  Gaps._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}
