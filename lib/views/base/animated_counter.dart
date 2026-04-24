// lib/views/base/animated_counter.dart
// Counts from 0 up to [value] the first time it appears on screen.

import 'package:flutter/material.dart';

class AnimatedCounter extends StatefulWidget {
  final int value;
  final String suffix;
  final String label;
  final Duration duration;
  final TextStyle? valueStyle;
  final TextStyle? labelStyle;

  const AnimatedCounter({
    super.key,
    required this.value,
    required this.label,
    this.suffix = "",
    this.duration = const Duration(milliseconds: 1600),
    this.valueStyle,
    this.labelStyle,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _start() {
    if (_started) return;
    _started = true;
    _ctrl.forward();
  }

  @override
  Widget build(BuildContext context) {
    final valueStyle = widget.valueStyle ??
        const TextStyle(
          color: Color(0xFF00FF88),
          fontSize: 42,
          fontWeight: FontWeight.bold,
          fontFamily: "monospace",
        );
    final labelStyle = widget.labelStyle ??
        const TextStyle(
          color: Colors.white70,
          fontSize: 13,
          letterSpacing: 1.2,
        );

    return _VisibilityTrigger(
      onVisible: _start,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) {
          final current = (widget.value * _anim.value).toInt();
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text("$current${widget.suffix}", style: valueStyle),
              ),
              const SizedBox(height: 6),
              Text(
                widget.label.toUpperCase(),
                style: labelStyle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Simple visibility trigger that fires once when the widget is in viewport.
class _VisibilityTrigger extends StatefulWidget {
  final Widget child;
  final VoidCallback onVisible;
  const _VisibilityTrigger({required this.child, required this.onVisible});

  @override
  State<_VisibilityTrigger> createState() => _VisibilityTriggerState();
}

class _VisibilityTriggerState extends State<_VisibilityTrigger> {
  bool _fired = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_fired) {
        _fired = true;
        widget.onVisible();
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
