import 'package:flutter/material.dart';

/// Endless horizontal ticker with faded edges (the reference's `.marquee`).
///
/// [children] is laid out three times in a non-interactive horizontal scroll
/// view that is advanced by exactly one copy's width per cycle, so the loop
/// is seamless.
class Marquee extends StatefulWidget {
  const Marquee({
    super.key,
    required this.children,
    this.duration = const Duration(seconds: 40),
  });

  final List<Widget> children;
  final Duration duration;

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: widget.duration)..repeat();
  final _scroll = ScrollController();
  final _firstKey = GlobalKey();
  double _w = 0;

  @override
  void initState() {
    super.initState();
    _c.addListener(_tick);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _tick() {
    if (_w > 0 && _scroll.hasClients) {
      final max = _scroll.position.maxScrollExtent;
      _scroll.jumpTo((_w * _c.value).clamp(0.0, max));
    }
  }

  void _measure() {
    final b = _firstKey.currentContext?.findRenderObject() as RenderBox?;
    if (b != null && b.hasSize && b.size.width != _w && mounted) {
      _w = b.size.width;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    Widget copy([Key? key]) => Row(
          key: key,
          mainAxisSize: MainAxisSize.min,
          children: widget.children,
        );

    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) => const LinearGradient(
        colors: [
          Color(0x00FFFFFF),
          Color(0xFFFFFFFF),
          Color(0xFFFFFFFF),
          Color(0x00FFFFFF),
        ],
        stops: [0, .1, .9, 1],
      ).createShader(r),
      child: SingleChildScrollView(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [copy(_firstKey), copy(), copy()],
        ),
      ),
    );
  }
}
