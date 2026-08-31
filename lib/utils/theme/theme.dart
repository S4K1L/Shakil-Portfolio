import 'package:flutter/material.dart';

import 'typography.dart';

/// The "Signal" palette.
///
/// One brand hue (indigo) and one signal hue (mint) carry the whole system.
/// Gold appears only on awards. The discipline matters: the previous palette
/// put an indigo→mint gradient on every element, which is exactly what made
/// it read as generic. Gradients are now a scarce resource — see [Grads].
abstract final class AppColors {
  // ── Ground ──────────────────────────────────────────────────────
  /// Page background. Near-black with a blue cast so the accents sit warm
  /// against it rather than vibrating on pure #000.
  static const Color background = Color(0xFF06070C);

  /// Chrome bars, dialogs, anything floating above the page.
  static const Color surface = Color(0xFF0A0C13);

  /// Default panel fill.
  static const Color card = Color(0xFF0F121B);

  /// Panel fill one step closer to the viewer (hover, active, nested).
  static const Color raised = Color(0xFF151926);

  // ── Brand ───────────────────────────────────────────────────────
  static const Color accent = Color(0xFF6D6BFF);
  static const Color accentDim = Color(0xFF9B9AFF);

  /// Accent at 9% — tinted fills for active/hover states.
  static const Color accentWash = Color(0x176D6BFF);

  // ── Signal ──────────────────────────────────────────────────────
  /// Reserved for "live", "active", "available", "verified". Never decorative.
  static const Color signal = Color(0xFF22E7C8);
  static const Color signalDim = Color(0xFF7DF3E1);
  static const Color signalWash = Color(0x1522E7C8);

  /// Awards and competition wins only.
  static const Color gold = Color(0xFFFFC65C);

  // ── Text ────────────────────────────────────────────────────────
  static const Color textHi = Color(0xFFEDF0F7);
  static const Color textMid = Color(0xFFA8B0C4);
  static const Color textLo = Color(0xFF5C6478);

  // ── Lines ───────────────────────────────────────────────────────
  static const Color line = Color(0x14FFFFFF);
  static const Color lineHi = Color(0x26FFFFFF);
  static const Color lineAccent = Color(0x4D6D6BFF);
  static const Color lineSignal = Color(0x4D22E7C8);
}

/// The two gradients allowed in the system.
///
/// [brand] is for the single primary action on a page and the active nav pill.
/// [edge] is for hairlines and bracket accents that need to fade out.
abstract final class Grads {
  static const LinearGradient brand = LinearGradient(
    colors: [AppColors.accent, AppColors.signal],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient edge = LinearGradient(
    colors: [AppColors.accent, Color(0x0022E7C8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

abstract final class Themes {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.signal,
      surface: AppColors.surface,
      onSurface: AppColors.textHi,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: scheme,
      textTheme: AppType.textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      tooltipTheme: TooltipThemeData(
        decoration: const BoxDecoration(
          color: AppColors.raised,
          border: Border.fromBorderSide(
            BorderSide(color: AppColors.lineHi),
          ),
        ),
        textStyle: AppType.mono(size: 11, color: AppColors.textHi),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        waitDuration: const Duration(milliseconds: 400),
      ),
    );
  }
}
