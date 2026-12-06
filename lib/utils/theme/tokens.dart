import 'package:flutter/material.dart';

/// Palette lifted from the reference design's `:root` variables.
abstract final class AppColors {
  static const bg = Color(0xFFEEF0F3);
  static const paper = Color(0xFFFFFFFF);
  static const ink = Color(0xFF111216);
  static const dim = Color(0xFF676B74);
  static const faint = Color(0xFFA3A7B0);
  static const line = Color(0x1A141414);
  static const body = Color(0xFF3F434B);
  static const deep = Color(0xFF2A2D34);

  static const c1 = Color(0xFFFF5A36); // orange
  static const c2 = Color(0xFF3346FF); // blue
  static const c3 = Color(0xFFC6F05A); // lime
  static const c4 = Color(0xFFFF7CCF); // pink
  static const c5 = Color(0xFFFFCF3D); // yellow
  static const c6 = Color(0xFF00B88A); // green

  /// `tone(2)` == `--c2`.
  static const _tones = [c1, c2, c3, c4, c5, c6];
  static Color tone(int n) => _tones[(n - 1) % 6];
  static Color cycle(int i) => _tones[i % 6];

  /// Tones whose tile text is white in the reference (`.t1`, `.t2`).
  static bool isDarkTone(Color c) => c == c1 || c == c2;
}

/// CSS `clamp(min, vw%, max)`.
double clampVw(double w, double min, double vw, double max) =>
    (w * vw / 100).clamp(min, max).toDouble();

abstract final class Breaks {
  /// `@media (max-width: 1100px)`
  static bool navCollapsed(double w) => w <= 1100;

  /// `@media (max-width: 900px)`
  static bool tablet(double w) => w <= 900;

  /// `@media (max-width: 600px)`
  static bool phone(double w) => w <= 600;
}

/// Shared easing from the reference: `cubic-bezier(.2,.8,.2,1)`.
const Curve kEaseOut = Cubic(.2, .8, .2, 1);
