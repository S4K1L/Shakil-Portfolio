// lib/views/base/cursor_trail.dart
// A neon glowing particle trail that follows the mouse cursor.
// Layered below the Lottie robot so they coexist beautifully.

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

class CursorTrail extends StatefulWidget {
  final Widget child;
  final Color color;
  final int maxPoints;

  const CursorTrail({
    super.key,
    required this.child,
    this.color = const Color(0xFF00FF88),
    this.maxPoints = 32,
  });

  @override
  State<CursorTrail> createState() => _CursorTrailState();
}

class _TrailPoint {
  Offset position;
  double life;
  final double size;
  _TrailPoint(this.position, this.life, this.size);
}

class _CursorTrailState extends State<CursorTrail>
    with SingleTickerProviderStateMixin {
  final List<_TrailPoint> _points = [];
  Offset? _last;
  late final Ticker _ticker;
  final math.Random _rng = math.Random();

  bool get _mouseConnected =>
      RendererBinding.instance.mouseTracker.mouseIsConnected;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    if (_points.isEmpty) return;
    for (final p in _points) {
      p.life -= 0.03;
      if (p.life < 0) p.life = 0;
    }
    _points.removeWhere((p) => p.life <= 0.001);
    if (mounted) setState(() {});
  }

  void _addPoint(Offset pos) {
    if (_last != null) {
      final dx = pos.dx - _last!.dx;
      final dy = pos.dy - _last!.dy;
      final dist = math.sqrt(dx * dx + dy * dy);
      final steps = math.min(6, (dist / 8).ceil()).clamp(1, 6);
      for (int i = 1; i <= steps; i++) {
        final t = i / steps;
        final interp = Offset(_last!.dx + dx * t, _last!.dy + dy * t);
        _points.add(
            _TrailPoint(interp, 1.0, 2.5 + _rng.nextDouble() * 2.5));
      }
    } else {
      _points.add(_TrailPoint(pos, 1.0, 3.0));
    }
    while (_points.length > widget.maxPoints * 4) {
      _points.removeAt(0);
    }
    _last = pos;
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: false,
      onHover: (e) {
        _addPoint(e.localPosition);
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          widget.child,
          if (_mouseConnected)
            IgnorePointer(
              child: CustomPaint(
                painter: _TrailPainter(
                  points: _points,
                  baseColor: widget.color,
                ),
                size: Size.infinite,
              ),
            ),
        ],
      ),
    );
  }
}

class _TrailPainter extends CustomPainter {
  final List<_TrailPoint> points;
  final Color baseColor;
  _TrailPainter({required this.points, required this.baseColor});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in points) {
      final glowPaint = Paint()
        ..color = baseColor.withValues(alpha: 0.30 * p.life)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(p.position, p.size * 2.2 * p.life, glowPaint);

      final corePaint = Paint()
        ..color = Color.lerp(baseColor, Colors.white, 0.55)!
            .withValues(alpha: 0.9 * p.life)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(p.position, p.size * p.life, corePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TrailPainter oldDelegate) => true;
}
