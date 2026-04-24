// lib/views/base/tech_marquee.dart
// Continuous horizontal tech stack marquee.

import 'package:flutter/material.dart';

class TechMarquee extends StatefulWidget {
  final List<String> items;
  final double speed; // pixels per second
  final bool reverse;

  const TechMarquee({
    super.key,
    required this.items,
    this.speed = 40,
    this.reverse = false,
  });

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee>
    with SingleTickerProviderStateMixin {
  late final ScrollController _controller;
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(hours: 1),
    )..addListener(_onTick);
    WidgetsBinding.instance.addPostFrameCallback((_) => _anim.forward());
  }

  void _onTick() {
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    if (max <= 0) return;
    final delta = widget.speed / 60; // ~60fps
    double next = _controller.offset + (widget.reverse ? -delta : delta);
    if (next >= max) next = 0;
    if (next < 0) next = max;
    _controller.jumpTo(next);
  }

  @override
  void dispose() {
    _anim.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doubled = [...widget.items, ...widget.items, ...widget.items];
    return SizedBox(
      height: 54,
      child: ShaderMask(
        shaderCallback: (rect) => const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: [0.0, 0.08, 0.92, 1.0],
        ).createShader(rect),
        blendMode: BlendMode.dstIn,
        child: ListView.separated(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: doubled.length,
          separatorBuilder: (_, __) => _Diamond(),
          itemBuilder: (_, i) => Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                doubled[i].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Diamond extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Transform.rotate(
        angle: 0.785,
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.greenAccent.withValues(alpha: 0.8),
            boxShadow: [
              BoxShadow(
                color: Colors.greenAccent.withValues(alpha: 0.6),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
