import 'package:flutter/material.dart';

/// Centralized design tokens for the portfolio.
class AppColors {
  static const Color background = Color(0xFF05090A);
  static const Color surface = Color(0xFF0B1214);
  static const Color accent = Color(0xFF00FF88);
  static const Color accentSoft = Color(0x3300FF88);
  static const Color neonCyan = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFFB388FF);
  static const Color textHi = Colors.white;
  static const Color textMid = Colors.white70;
  static const Color textLo = Colors.white54;
  static const Color border = Color(0x22FFFFFF);
}

class Themes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.teal,
    fontFamily: "Orbitron",
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.accent,
    fontFamily: "Orbitron",
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppColors.textHi),
      displayMedium: TextStyle(color: AppColors.textHi),
      bodyLarge: TextStyle(color: AppColors.textMid),
      bodyMedium: TextStyle(color: AppColors.textMid),
      bodySmall: TextStyle(color: AppColors.textLo),
    ),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.neonCyan,
      surface: AppColors.surface,
    ),
  );
}
