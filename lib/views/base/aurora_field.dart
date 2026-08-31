import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';

/// The ambient backdrop: slow-drifting light, a measured grid, and a vignette.
///
/// Structured as three separately-bounded layers so only the drifting light
/// repaints each frame. The grid and vignette are static and sit behind their
/// own [RepaintBoundary]s, so the ambient animation never dirties them.
class AuroraField extends StatefulWidget {
  const AuroraField({super.key});

  @override
  State<AuroraField> createState() => _AuroraFieldState();
}

class _AuroraFieldState extends State<AuroraField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: Motion.ambient,
  )..repeat();

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.background),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _drift,
            builder: (_, __) => CustomPaint(
              painter: _AuroraPainter(_drift.value),
              isComplex: true,
            ),
          ),
        ),
        const RepaintBoundary(
          child: CustomPaint(painter: _GridPainter()),
        ),
        // Vignette: pulls the eye to the centre column and stops the grid
        // from fighting the content at the page edges.
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              radius: 1.1,
              colors: [Color(0x00000000), Color(0x99000000)],
              stops: [0.55, 1.0],
            ),
          ),
        ),
      ],
    );
  }
}

/// Three coloured lights orbiting on slow, mutually-prime cycles so the
/// composition never visibly repeats.
class _AuroraPainter extends CustomPainter {
  const _AuroraPainter(this.t);

  final double t;

  //                       colour             intens radius speed phase  x     y
  static const _lights = <_Light>[
    _Light(AppColors.accent, 0.30, 0.72, 1.00, 0.00, 0.82, 0.10),
    _Light(AppColors.signal, 0.16, 0.62, 0.71, 0.33, 0.14, 0.88),
    _Light(Color(0xFFB16BFF), 0.11, 0.95, 0.43, 0.66, 0.50, 0.35),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final tau = 2 * math.pi;
    for (final l in _lights) {
      final angle = tau * (t * l.speed + l.phase);
      final cx = size.width * (l.originX + 0.16 * math.cos(angle));
      final cy = size.height * (l.originY + 0.20 * math.sin(angle));
      final radius = size.shortestSide * l.radius;

      canvas.drawCircle(
        Offset(cx, cy),
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              l.color.withValues(alpha: l.intensity),
              l.color.withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(center: Offset(cx, cy), radius: radius),
          ),
      );
    }
  }

  @override
  bool shouldRepaint(_AuroraPainter old) => old.t != t;
}

class _Light {
  const _Light(
    this.color,
    this.intensity,
    this.radius,
    this.speed,
    this.phase,
    this.originX,
    this.originY,
  );

  final Color color;
  final double intensity;

  /// As a fraction of the viewport's shortest side.
  final double radius;

  /// Orbits per full cycle of the driving controller.
  final double speed;

  /// Starting offset around the orbit, in turns. Spacing these apart is what
  /// keeps the three lights from moving as one blob.
  final double phase;

  final double originX;
  final double originY;
}

/// A fine grid with a brighter rule every fifth line — the "measured" look
/// borrowed from engineering drawings and HUDs. Cheap: two colours, no
/// gradients, never repaints.
class _GridPainter extends CustomPainter {
  const _GridPainter();

  static const double _cell = 44;
  static const int _majorEvery = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final minor = Paint()
      ..color = Colors.white.withValues(alpha: 0.018)
      ..strokeWidth = 1;
    final major = Paint()
      ..color = Colors.white.withValues(alpha: 0.038)
      ..strokeWidth = 1;

    var i = 0;
    for (double x = 0; x <= size.width; x += _cell, i++) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        i % _majorEvery == 0 ? major : minor,
      );
    }
    i = 0;
    for (double y = 0; y <= size.height; y += _cell, i++) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        i % _majorEvery == 0 ? major : minor,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}
