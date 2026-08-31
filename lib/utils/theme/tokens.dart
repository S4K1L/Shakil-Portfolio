/// Design tokens for the "Signal" design system.
///
/// Everything spatial, temporal and structural lives here so the whole surface
/// can be retuned from one file. Nothing in this file depends on Flutter's
/// Material theme — these are raw constants used directly by widgets.
library;

import 'package:flutter/widgets.dart';

/// Layout breakpoints. Named for intent, not for devices.
abstract final class Breaks {
  /// Below this the layout collapses to a single column.
  static const double compact = 760;

  /// Below this we are on a narrow desktop / large tablet.
  static const double medium = 1100;

  /// Above this the widest grids unlock.
  static const double wide = 1400;

  static bool isCompact(BuildContext c) =>
      MediaQuery.sizeOf(c).width < compact;

  static bool isMedium(BuildContext c) {
    final w = MediaQuery.sizeOf(c).width;
    return w >= compact && w < medium;
  }
}

/// 4pt spacing scale. Use these instead of magic numbers.
abstract final class Space {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  /// Vertical rhythm between major page sections.
  static const double section = 72;

  /// Page gutter on compact / roomy viewports.
  static const double gutterCompact = 20;
  static const double gutter = 52;

  /// Maximum content measure — nothing spans wider than this.
  static const double maxContent = 1240;
}

/// Corner radii. The system is deliberately low-radius: sharp corners plus
/// bracket accents read as instrumentation, high radius reads as consumer app.
abstract final class Radii {
  static const Radius panel = Radius.circular(4);
  static const Radius control = Radius.circular(6);
  static const Radius pill = Radius.circular(999);

  static const BorderRadius panelAll = BorderRadius.all(panel);
  static const BorderRadius controlAll = BorderRadius.all(control);
  static const BorderRadius pillAll = BorderRadius.all(pill);
}

/// Motion. Two durations and two curves — resisting the urge to add more is
/// what keeps a large surface feeling like one product.
abstract final class Motion {
  /// Hover / state feedback. Must feel instant.
  static const Duration fast = Duration(milliseconds: 160);

  /// Entrances, expansions, page transitions.
  static const Duration base = Duration(milliseconds: 320);

  /// Ambient loops (background drift, marquee, pulse).
  static const Duration ambient = Duration(seconds: 24);

  static const Curve out = Curves.easeOutCubic;
  static const Curve inOut = Curves.easeInOutCubic;

  /// Stagger step for list/grid entrances, capped so long lists don't crawl.
  static Duration stagger(int index, {int step = 45, int cap = 8}) =>
      Duration(milliseconds: step * (index < cap ? index : cap));
}

/// Hairline widths. Borders in this system are always sub-pixel-crisp lines,
/// never chunky strokes.
abstract final class Lines {
  static const double hair = 1.0;
  static const double bracket = 1.4;
}
