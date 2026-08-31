import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Cosmic color palette matching the reference UI
  static const Color deepSpace = Color(0xFF0B0B2B);
  static const Color cosmicPurple = Color(0xFF1A0A3E);
  static const Color nebulaPurple = Color(0xFF2D1B69);
  static const Color brightPurple = Color(0xFF6B3FA0);
  static const Color accentYellow = Color(0xFFFFD600);
  static const Color accentOrange = Color(0xFFFF9F1C);
  static const Color onlineGreen = Color(0xFF00E676);
  static const Color cardDark = Color(0xFF1E1235);
  static const Color cardBorder = Color(0xFF3D2A6D);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFFB8A9D4);

  static ThemeData get darkCosmic {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deepSpace,
      primaryColor: brightPurple,
      colorScheme: const ColorScheme.dark(
        primary: brightPurple,
        secondary: accentYellow,
        surface: cardDark,
        onPrimary: textWhite,
        onSecondary: deepSpace,
      ),
      textTheme: GoogleFonts.orbitronTextTheme(
        const TextTheme(
          displayLarge: TextStyle(color: textWhite, fontWeight: FontWeight.bold),
          displayMedium: TextStyle(color: textWhite, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(color: textWhite, fontWeight: FontWeight.w700),
          titleLarge: TextStyle(color: textWhite, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(color: textWhite),
          bodyMedium: TextStyle(color: textMuted),
        ),
      ).apply(
        bodyColor: textWhite,
        displayColor: textWhite,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentYellow,
          foregroundColor: deepSpace,
          elevation: 8,
          shadowColor: accentYellow.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: GoogleFonts.orbitron(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
