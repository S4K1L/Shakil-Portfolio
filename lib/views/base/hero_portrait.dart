import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';

/// The hero portrait, framed as an instrument readout.
///
/// A chamfered (corner-cut) frame rather than a circle, wrapped in a slowly
/// counter-rotating pair of dashed arcs and fixed cardinal tick marks. The
/// previous version was a full sweep-gradient ring spinning at 7s — a common
/// portfolio effect that read as decoration; the chamfer plus reticle reads
/// as a device.
class HeroPortrait extends StatefulWidget {
  const HeroPortrait({super.key, required this.size});

  final double size;

  @override
  State<HeroPortrait> createState() => _HeroPortraitState();
}

class _HeroPortraitState extends State<HeroPortrait>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 32),
  )..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final ring = s * 1.26;
    // Decode the 1.1 MB source at roughly the size we actually paint it.
    final decodeWidth = (s * MediaQuery.devicePixelRatioOf(context)).round();

    return SizedBox(
      width: ring,
      height: ring,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient bloom behind the frame.
          Container(
            width: s,
            height: s,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.22),
                  blurRadius: 90,
                  spreadRadius: -10,
                ),
                BoxShadow(
                  color: AppColors.signal.withValues(alpha: 0.10),
                  blurRadius: 120,
                  spreadRadius: -20,
                ),
              ],
            ),
          ),

          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _spin,
              builder: (_, __) => CustomPaint(
                size: Size.square(ring),
                painter: _ReticlePainter(_spin.value),
              ),
            ),
          ),

          ClipPath(
            clipper: const _ChamferClipper(cut: 26),
            child: Container(
              width: s,
              height: s,
              color: AppColors.card,
              child: _Graded(
                child: Image.asset(
                  'assets/images/profile.png',
                  width: s,
                  height: s,
                  fit: BoxFit.cover,
                  cacheWidth: decodeWidth,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ),
          ),

          // Frame drawn over the photo so the chamfer edge stays crisp.
          IgnorePointer(
            child: CustomPaint(
              size: Size.square(s),
              painter: const _ChamferFramePainter(cut: 26),
            ),
          ),

        ],
      ),
    );
  }
}

/// Colour-grades the portrait into the palette.
///
/// The current `profile.png` is a promotional graphic on a saturated green
/// background, with "SHAKIL MAHMUD / S4K1L / FLUTTER DEVELOPER" already set
/// into the artwork — it clashes with the indigo-and-mint system and repeats
/// the headline sitting beside it. Grading it keeps the hero coherent today.
///
/// **The real fix is a plain headshot on a neutral background.** Drop one in
/// at `assets/images/profile.png` and set [strength] to 0 to show it
/// untouched.
class _Graded extends StatelessWidget {
  const _Graded({required this.child});

  final Widget child;

  /// 0 = original image, 1 = full duotone.
  static const double strength = 0.72;

  /// Luminance-preserving desaturation (Rec. 601 weights).
  static const List<double> _desaturate = <double>[
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0, //
  ];

  @override
  Widget build(BuildContext context) {
    if (strength <= 0) return child;

    // Duotone: take luminosity from the photo, hue and saturation from a
    // brand gradient, then dial the original back in over the top.
    final duotone = ShaderMask(
      blendMode: BlendMode.color,
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF7A78FF), Color(0xFF2FBFB0)],
      ).createShader(rect),
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix(_desaturate),
        child: child,
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        duotone,
        Opacity(opacity: 1 - strength, child: child),
      ],
    );
  }
}

/// Builds a square with its four corners cut at 45°.
class _ChamferClipper extends CustomClipper<Path> {
  const _ChamferClipper({required this.cut});

  final double cut;

  @override
  Path getClip(Size size) => _chamferPath(size, cut);

  @override
  bool shouldReclip(_ChamferClipper old) => old.cut != cut;
}

Path _chamferPath(Size size, double cut) {
  final w = size.width, h = size.height;
  final c = math.min(cut, math.min(w, h) / 2);
  return Path()
    ..moveTo(c, 0)
    ..lineTo(w - c, 0)
    ..lineTo(w, c)
    ..lineTo(w, h - c)
    ..lineTo(w - c, h)
    ..lineTo(c, h)
    ..lineTo(0, h - c)
    ..lineTo(0, c)
    ..close();
}

class _ChamferFramePainter extends CustomPainter {
  const _ChamferFramePainter({required this.cut});

  final double cut;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      _chamferPath(size, cut),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = Lines.bracket
        ..shader = Grads.brand.createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(_ChamferFramePainter old) => old.cut != cut;
}

/// Two counter-rotating dashed arcs plus fixed cardinal ticks.
class _ReticlePainter extends CustomPainter {
  const _ReticlePainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final r = size.width / 2 - 2;
    final tau = 2 * math.pi;

    void arcs({
      required double radius,
      required Color color,
      required int count,
      required double sweep,
      required double phase,
      double width = 1.2,
    }) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..color = color;
      final rect = Rect.fromCircle(center: centre, radius: radius);
      for (var i = 0; i < count; i++) {
        canvas.drawArc(
          rect,
          phase + tau * i / count,
          sweep,
          false,
          paint,
        );
      }
    }

    // Outer: long, slow, indigo.
    arcs(
      radius: r,
      color: AppColors.accent.withValues(alpha: 0.55),
      count: 3,
      sweep: 0.72,
      phase: tau * t,
    );
    // Inner: short dashes, counter-rotating, mint.
    arcs(
      radius: r - 9,
      color: AppColors.signal.withValues(alpha: 0.40),
      count: 8,
      sweep: 0.14,
      phase: -tau * t * 1.6,
      width: 1.6,
    );

    // Fixed cardinal ticks — the stationary reference the arcs move against.
    final tick = Paint()
      ..color = AppColors.lineHi
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final a = tau * i / 4;
      final dir = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(
        centre + dir * (r + 1),
        centre + dir * (r - 6),
        tick,
      );
    }
  }

  @override
  bool shouldRepaint(_ReticlePainter old) => old.t != t;
}
