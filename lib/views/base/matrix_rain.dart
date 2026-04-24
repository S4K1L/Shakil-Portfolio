// lib/views/base/matrix_rain.dart
// Subtle green matrix-code rain background. Purely visual, low-opacity.

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class MatrixRain extends StatefulWidget {
  final double opacity;
  final Color color;
  final int columnWidth;
  final double speed;

  const MatrixRain({
    super.key,
    this.opacity = 0.10,
    this.color = const Color(0xFF00FF88),
    this.columnWidth = 18,
    this.speed = 1.2,
  });

  @override
  State<MatrixRain> createState() => _MatrixRainState();
}

class _Column {
  double y;
  double speed;
  double length;
  _Column(this.y, this.speed, this.length);
}

class _MatrixRainState extends State<MatrixRain>
    with SingleTickerProviderStateMixin {
  final math.Random _rng = math.Random();
  final List<_Column> _cols = [];
  Size _size = Size.zero;
  late final Ticker _ticker;

  static const String _glyphs =
      "01アイウエオカキクケコサシスセソタチツテトナニヌネノ<>{}[]=+*#@\$%&/\\";

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  void _initColumns(Size size) {
    if (_size == size && _cols.isNotEmpty) return;
    _size = size;
    _cols.clear();
    final count = (size.width / widget.columnWidth).ceil();
    for (int i = 0; i < count; i++) {
      _cols.add(_Column(
        _rng.nextDouble() * size.height,
        0.4 + _rng.nextDouble() * 1.2,
        8 + _rng.nextInt(18).toDouble(),
      ));
    }
  }

  void _onTick(Duration d) {
    if (_cols.isEmpty) return;
    for (final c in _cols) {
      c.y += c.speed * widget.speed;
      if (c.y - c.length * 14 > _size.height) {
        c.y = -c.length * 14;
        c.speed = 0.4 + _rng.nextDouble() * 1.2;
        c.length = 8 + _rng.nextInt(18).toDouble();
      }
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final size = Size(constraints.maxWidth, constraints.maxHeight);
      _initColumns(size);
      return IgnorePointer(
        child: Opacity(
          opacity: widget.opacity,
          child: CustomPaint(
            painter: _MatrixPainter(
              cols: _cols,
              color: widget.color,
              columnWidth: widget.columnWidth.toDouble(),
              glyphs: _glyphs,
              rng: _rng,
            ),
            size: size,
          ),
        ),
      );
    });
  }
}

class _MatrixPainter extends CustomPainter {
  final List<_Column> cols;
  final Color color;
  final double columnWidth;
  final String glyphs;
  final math.Random rng;

  _MatrixPainter({
    required this.cols,
    required this.color,
    required this.columnWidth,
    required this.glyphs,
    required this.rng,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double lineHeight = 14;
    for (int i = 0; i < cols.length; i++) {
      final col = cols[i];
      final x = i * columnWidth;
      for (int k = 0; k < col.length; k++) {
        final y = col.y - k * lineHeight;
        if (y < 0 || y > size.height) continue;
        final glyph = glyphs[(i * 31 + k * 7 + (col.y ~/ 14)) % glyphs.length];
        final isHead = k == 0;
        final fadeT = 1 - (k / col.length);
        final tp = TextPainter(
          text: TextSpan(
            text: glyph,
            style: TextStyle(
              fontFamily: "monospace",
              fontSize: 12,
              color: isHead
                  ? Colors.white.withValues(alpha: 0.9 * fadeT)
                  : color.withValues(alpha: 0.75 * fadeT),
              fontWeight: isHead ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          textDirection: TextDirection.ltr,
        );
        tp.layout();
        tp.paint(canvas, Offset(x, y));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MatrixPainter oldDelegate) => true;
}
