// lib/views/base/magnetic_button.dart
// A button that subtly attracts the cursor on hover, with neon glow + shimmer.

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class MagneticButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final bool primary;

  const MagneticButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.color = const Color(0xFF00FF88),
    this.primary = false,
  });

  @override
  State<MagneticButton> createState() => _MagneticButtonState();
}

class _MagneticButtonState extends State<MagneticButton>
    with SingleTickerProviderStateMixin {
  Offset _pull = Offset.zero;
  bool _hover = false;
  late AnimationController _shimmer;

  @override
  void initState() {
    super.initState();
    _shimmer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  void _onHover(PointerHoverEvent e, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final delta = e.localPosition - center;
    setState(() {
      _pull = Offset(
        (delta.dx / size.width) * 14,
        (delta.dy / size.height) * 10,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgStart = widget.primary
        ? widget.color.withValues(alpha: 0.25)
        : widget.color.withValues(alpha: 0.08);
    final bgEnd = widget.primary
        ? widget.color.withValues(alpha: 0.1)
        : Colors.white.withValues(alpha: 0.02);

    return LayoutBuilder(builder: (context, constraints) {
      return MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() {
          _hover = false;
          _pull = Offset.zero;
        }),
        onHover: (e) {
          final size = Size(constraints.maxWidth == double.infinity
              ? 160
              : constraints.maxWidth,
              44);
          _onHover(e, size);
        },
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            transform: Matrix4.identity()
              ..translateByDouble(_pull.dx, _pull.dy, 0, 1),
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.color.withValues(alpha: _hover ? 0.9 : 0.55),
                width: 1.1,
              ),
              gradient: LinearGradient(
                colors: [bgStart, bgEnd],
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: _hover ? 0.45 : 0.18),
                  blurRadius: _hover ? 24 : 12,
                  spreadRadius: _hover ? 2 : 0.5,
                ),
              ],
            ),
            child: AnimatedBuilder(
              animation: _shimmer,
              builder: (context, child) {
                return ShaderMask(
                  shaderCallback: (rect) {
                    final t = _shimmer.value;
                    return LinearGradient(
                      begin: Alignment(-1 + t * 2, 0),
                      end: Alignment(1 + t * 2, 0),
                      colors: [
                        widget.color,
                        Colors.white,
                        widget.color,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ).createShader(rect);
                  },
                  blendMode: BlendMode.srcIn,
                  child: child,
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(widget.icon, size: 18, color: widget.color),
                  const SizedBox(width: 10),
                  Text(
                    widget.label,
                    style: TextStyle(
                      color: widget.color,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
