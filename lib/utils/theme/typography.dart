import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'theme.dart';

/// Typography for the "Signal" system.
///
/// Two families, each with a job:
///
/// * **Space Grotesk** — display and body. Geometric with odd, deliberate
///   details (the tail on the `a`, the flat-topped `t`) that keep it from
///   looking like every other neo-grotesque.
/// * **JetBrains Mono** — every micro-label, eyebrow, badge, key-cap, stat
///   caption and nav item. Wide-tracked uppercase mono is what makes the page
///   read as an instrument panel rather than a landing page. This single
///   choice does more brand work than any glow effect.
///
/// The old theme declared `fontFamily: 'Orbitron'` with no matching `fonts:`
/// entry in pubspec.yaml, so every glyph silently fell back to the system
/// font and the intended identity never rendered at all.
abstract final class AppType {
  static TextStyle display({
    required double size,
    Color color = AppColors.textHi,
    FontWeight weight = FontWeight.w700,
    double tracking = -0.5,
    double height = 1.04,
  }) =>
      GoogleFonts.spaceGrotesk(
        fontSize: size,
        color: color,
        fontWeight: weight,
        letterSpacing: tracking,
        height: height,
      );

  static TextStyle body({
    double size = 14,
    Color color = AppColors.textMid,
    FontWeight weight = FontWeight.w400,
    double height = 1.7,
  }) =>
      GoogleFonts.spaceGrotesk(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: height,
      );

  static TextStyle mono({
    double size = 11,
    Color color = AppColors.textLo,
    FontWeight weight = FontWeight.w500,
    double tracking = 1.6,
    double height = 1.4,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        color: color,
        fontWeight: weight,
        letterSpacing: tracking,
        height: height,
      );

  /// The system's signature micro-label: wide-tracked uppercase mono.
  /// Callers pass already-uppercased text.
  static TextStyle label({
    double size = 10,
    Color color = AppColors.textLo,
    FontWeight weight = FontWeight.w700,
  }) =>
      mono(size: size, color: color, weight: weight, tracking: 2.4);

  static TextTheme get textTheme => TextTheme(
        displayLarge: display(size: 64),
        displayMedium: display(size: 44),
        displaySmall: display(size: 32),
        headlineMedium: display(size: 24, tracking: -0.2),
        titleMedium: display(size: 16, weight: FontWeight.w600, height: 1.3),
        bodyLarge: body(size: 15),
        bodyMedium: body(),
        bodySmall: body(size: 13),
        labelLarge: label(size: 11),
        labelMedium: label(),
        labelSmall: label(size: 9),
      );
}
