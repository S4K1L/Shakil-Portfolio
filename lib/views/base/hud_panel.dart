import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';

/// The signature surface of the system.
///
/// A low-radius panel with a hairline border and four L-shaped corner
/// brackets. The brackets are the whole idea: they read as a targeting
/// reticle / instrument bezel, and because they only touch the corners the
/// panel stays quiet until you hover it, at which point the brackets extend
/// and take the accent colour.
///
/// This replaces the `BoxDecoration(color: card, border: …, boxShadow: …)`
/// block that was copy-pasted across roughly fifteen widgets, each with
/// slightly different radii, hover colours and shadow blurs.
class HudPanel extends StatefulWidget {
  const HudPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Space.xl),
    this.onTap,
    this.interactive = false,
    this.accent = AppColors.accent,
    this.fill = AppColors.card,
    this.lift = 4,
    this.bracketLength = 14,
    this.clip = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Whether the panel responds to pointer hover. Implied by [onTap].
  final bool interactive;

  /// Colour of the corner brackets and hover glow. Use [AppColors.signal]
  /// for live/active surfaces, [AppColors.gold] for awards.
  final Color accent;

  final Color fill;

  /// How far the panel rises on hover. Set to 0 for panels inside a
  /// scrolling grid where motion would feel noisy.
  final double lift;

  final double bracketLength;

  /// Clip the child to the panel bounds — needed when the child paints to
  /// the edges (e.g. a project screenshot).
  final bool clip;

  @override
  State<HudPanel> createState() => _HudPanelState();
}

class _HudPanelState extends State<HudPanel> {
  bool _hover = false;

  bool get _reactive => widget.interactive || widget.onTap != null;

  @override
  Widget build(BuildContext context) {
    final active = _hover && _reactive;

    Widget panel = AnimatedContainer(
      duration: Motion.fast,
      curve: Motion.out,
      transform: Matrix4.translationValues(0, active ? -widget.lift : 0, 0),
      decoration: BoxDecoration(
        color: active ? AppColors.raised : widget.fill,
        borderRadius: Radii.panelAll,
        border: Border.all(
          color: active ? AppColors.lineHi : AppColors.line,
          width: Lines.hair,
        ),
        boxShadow: active
            ? [
                BoxShadow(
                  color: widget.accent.withValues(alpha: 0.16),
                  blurRadius: 28,
                  spreadRadius: -4,
                ),
              ]
            : const [],
      ),
      foregroundDecoration: _BracketDecoration(
        color: widget.accent,
        opacity: active ? 1.0 : 0.34,
        length: active ? widget.bracketLength + 5 : widget.bracketLength,
      ),
      clipBehavior: widget.clip ? Clip.antiAlias : Clip.none,
      padding: widget.clip ? EdgeInsets.zero : widget.padding,
      child: widget.clip
          ? Padding(padding: widget.padding, child: widget.child)
          : widget.child,
    );

    if (widget.onTap != null) {
      panel = GestureDetector(onTap: widget.onTap, child: panel);
    }

    if (!_reactive) return panel;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: panel,
    );
  }
}

/// Paints the four corner brackets over a panel.
///
/// Implemented as a [Decoration] rather than a wrapping [CustomPaint] so it
/// can ride along inside [AnimatedContainer.foregroundDecoration] and get
/// tweened for free when hover state changes.
class _BracketDecoration extends Decoration {
  const _BracketDecoration({
    required this.color,
    required this.opacity,
    required this.length,
  });

  final Color color;
  final double opacity;
  final double length;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _BracketPainter(this);

  @override
  _BracketDecoration lerpFrom(Decoration? a, double t) {
    if (a is! _BracketDecoration) return this;
    return _BracketDecoration(
      color: Color.lerp(a.color, color, t)!,
      opacity: a.opacity + (opacity - a.opacity) * t,
      length: a.length + (length - a.length) * t,
    );
  }

  @override
  _BracketDecoration lerpTo(Decoration? b, double t) {
    if (b is! _BracketDecoration) return this;
    return b.lerpFrom(this, t);
  }
}

class _BracketPainter extends BoxPainter {
  _BracketPainter(this.deco);

  final _BracketDecoration deco;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    final size = cfg.size;
    if (size == null || size.isEmpty) return;

    final paint = Paint()
      ..color = deco.color.withValues(alpha: deco.opacity)
      ..strokeWidth = Lines.bracket
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;

    // Keep brackets from meeting in the middle on very small panels.
    final len = deco.length.clamp(0.0, size.shortestSide / 2 - 2);
    final l = offset.dx, t = offset.dy;
    final r = l + size.width, b = t + size.height;

    // Inset by half a stroke so the bracket sits on the border, not outside.
    const i = Lines.bracket / 2;

    void bracket(double x, double y, double dx, double dy) {
      canvas
        ..drawLine(Offset(x, y), Offset(x + dx * len, y), paint)
        ..drawLine(Offset(x, y), Offset(x, y + dy * len), paint);
    }

    bracket(l + i, t + i, 1, 1); // top-left
    bracket(r - i, t + i, -1, 1); // top-right
    bracket(l + i, b - i, 1, -1); // bottom-left
    bracket(r - i, b - i, -1, -1); // bottom-right
  }
}
