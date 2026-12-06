import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// Plays [child] in during one slice ([begin]..[end], 0–1) of a shared
/// [animation]: fades, rises by [dy] px and eases up from [scaleFrom].
///
/// The tree shape never changes once built, so child state (hover, counters)
/// survives the end of the animation.
class Intro extends StatelessWidget {
  const Intro({
    super.key,
    required this.animation,
    required this.begin,
    required this.end,
    required this.child,
    this.dy = 24,
    this.dx = 0,
    this.scaleFrom = 1,
    this.curve = kEaseOut,
    this.alignment = Alignment.center,
  });

  final Animation<double> animation;
  final double begin;
  final double end;
  final double dy;
  final double dx;
  final double scaleFrom;
  final Curve curve;
  final Alignment alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final slice = Interval(begin, end, curve: curve);
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = slice.transform(animation.value);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset((1 - t) * dx, (1 - t) * dy),
            child: Transform.scale(
              scale: scaleFrom + (1 - scaleFrom) * t,
              alignment: alignment,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Eases its child toward the pointer. [depth] is the travel in px at the
/// edge of the hero; negative values move against the pointer (far layers).
class Parallax extends StatelessWidget {
  const Parallax({
    super.key,
    required this.pointer,
    required this.depth,
    required this.child,
  });

  /// Pointer position over the hero, each axis in -1..1.
  final ValueListenable<Offset> pointer;
  final double depth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Offset>(
      valueListenable: pointer,
      child: child,
      builder: (context, p, child) => TweenAnimationBuilder<Offset>(
        tween: Tween(end: p * depth),
        duration: const Duration(milliseconds: 700),
        curve: kEaseOut,
        child: child,
        builder: (context, o, child) => Transform.translate(
          offset: o,
          child: child,
        ),
      ),
    );
  }
}

/// A gentle endless bob for floating labels. [phase] offsets the cycle (0–1).
class Floaty extends StatelessWidget {
  const Floaty({
    super.key,
    required this.animation,
    required this.child,
    this.phase = 0,
    this.amplitude = 5,
    this.tilt = 1.2,
  });

  /// A repeating 0→1 animation shared by every floating label.
  final Animation<double> animation;
  final double phase;
  final double amplitude;

  /// Extra rotation at the swing's extremes, in degrees.
  final double tilt;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final a = (animation.value + phase) * 2 * math.pi;
        return Transform.translate(
          offset: Offset(math.cos(a * .5) * amplitude * .35,
              math.sin(a) * amplitude),
          child: Transform.rotate(
            angle: math.sin(a + 1) * tilt * math.pi / 180,
            child: child,
          ),
        );
      },
    );
  }
}
