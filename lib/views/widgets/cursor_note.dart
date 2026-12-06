import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// A Figma-style comment bubble: coloured pill with a cursor on its corner.
class CursorNote extends StatelessWidget {
  const CursorNote({
    super.key,
    required this.color,
    required this.text,
    this.who,
    this.fontSize = 15,
    this.angle = 0,
    this.textColor = Colors.white,
    this.padding = const EdgeInsets.fromLTRB(12, 9, 16, 9),
    this.cursorSize = 20,
    this.cursorOffset = -16,
    this.showCursor = true,
  });

  final Color color;
  final Color textColor;
  final String? who;
  final String text;
  final double fontSize;

  /// Degrees, like CSS `rotate`.
  final double angle;
  final EdgeInsets padding;
  final double cursorSize;
  final double cursorOffset;
  final bool showCursor;

  @override
  Widget build(BuildContext context) {
    final style = AppType.sans(fontSize, color: textColor, weight: FontWeight.w600);
    return Transform.rotate(
      angle: angle * math.pi / 180,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: padding,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x80141828),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                  spreadRadius: -12,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (who != null) ...[
                  Container(
                    padding: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: textColor == Colors.white
                              ? const Color(0x66FFFFFF)
                              : const Color(0x40141414),
                        ),
                      ),
                    ),
                    child: Text(
                      who!,
                      style: style.copyWith(
                        fontWeight: FontWeight.w700,
                        color: textColor.withValues(alpha: .85),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(text, style: style),
              ],
            ),
          ),
          if (showCursor)
            Positioned(
              top: cursorOffset,
              left: cursorOffset,
              child: CustomPaint(
                size: Size.square(cursorSize),
                painter: CursorPainter(color),
              ),
            ),
        ],
      ),
    );
  }
}

/// The reference's cursor glyph: `M4 2.5l15 8.2-6.6 1.6-3.1 6.9z` on a 24 grid.
class CursorPainter extends CustomPainter {
  const CursorPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final path = Path()
      ..moveTo(4 * s, 2.5 * s)
      ..relativeLineTo(15 * s, 8.2 * s)
      ..relativeLineTo(-6.6 * s, 1.6 * s)
      ..relativeLineTo(-3.1 * s, 6.9 * s)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6 * s
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(CursorPainter old) => old.color != color;
}
