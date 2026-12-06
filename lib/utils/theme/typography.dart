import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

/// Gloock (display serif) · Onest (UI sans) · Spline Sans Mono (labels).
abstract final class AppType {
  /// Display serif. [tracking] is in em, like the CSS `letter-spacing`.
  static TextStyle display(
    double size, {
    Color color = AppColors.ink,
    double height = 1,
    double tracking = -.02,
  }) =>
      GoogleFonts.gloock(
        fontSize: size,
        color: color,
        height: height,
        letterSpacing: size * tracking,
        fontWeight: FontWeight.w400,
      ).copyWith(leadingDistribution: TextLeadingDistribution.even);

  static TextStyle sans(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w400,
    double height = 1.3,
    double tracking = 0,
  }) =>
      GoogleFonts.onest(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: height,
        letterSpacing: tracking,
      ).copyWith(leadingDistribution: TextLeadingDistribution.even);

  static TextStyle mono(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w500,
  }) =>
      GoogleFonts.splineSansMono(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: 1.4,
      );
}
