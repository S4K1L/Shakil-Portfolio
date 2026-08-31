import 'dart:async';

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import 'hud_panel.dart';

/// Auto-advancing testimonial panel. Pauses on hover so a reader is never
/// cut off mid-quote, and the progress ticks are clickable.
class TestimonialSection extends StatefulWidget {
  const TestimonialSection({super.key, required this.testimonials});

  final List<Map<String, String>> testimonials;

  @override
  State<TestimonialSection> createState() => _TestimonialSectionState();
}

class _TestimonialSectionState extends State<TestimonialSection> {
  static const _interval = Duration(seconds: 7);

  int _index = 0;
  Timer? _timer;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  void _restart() {
    _timer?.cancel();
    _timer = Timer.periodic(_interval, (_) {
      if (!mounted || _paused) return;
      setState(() => _index = (_index + 1) % widget.testimonials.length);
    });
  }

  void _select(int i) {
    setState(() => _index = i);
    _restart();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.testimonials[_index];

    return MouseRegion(
      onEnter: (_) => _paused = true,
      onExit: (_) => _paused = false,
      child: HudPanel(
        padding: const EdgeInsets.all(Space.xxl - 4),
        bracketLength: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'WHAT PEOPLE SAY',
                  style: AppType.label(size: 9, color: AppColors.textLo),
                ),
                const Spacer(),
                for (var i = 0; i < widget.testimonials.length; i++)
                  GestureDetector(
                    onTap: () => _select(i),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: AnimatedContainer(
                        duration: Motion.fast,
                        margin: const EdgeInsets.only(left: 4),
                        width: i == _index ? 20 : 8,
                        height: 3,
                        color: i == _index
                            ? AppColors.signal
                            : AppColors.lineHi,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Space.xl),
            // AnimatedSwitcher stacks the outgoing and incoming children, so
            // a plain crossfade paints two different quotes over each other.
            // These intervals make the swap effectively sequential: the old
            // quote is gone before the new one starts arriving.
            AnimatedSwitcher(
              duration: Motion.base,
              switchOutCurve: const Interval(0, 0.45, curve: Curves.easeIn),
              switchInCurve: const Interval(0.55, 1, curve: Curves.easeOut),
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topLeft,
                children: [...previous, if (current != null) current],
              ),
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.06),
                    end: Offset.zero,
                  ).animate(a),
                  child: child,
                ),
              ),
              child: Column(
                key: ValueKey(_index),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Floor the quote block so the panel doesn't resize as
                  // testimonials of different lengths rotate through.
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 112),
                    child: Text(
                      t['quote']!,
                      style: AppType.body(
                        size: 15.5,
                        color: AppColors.textHi,
                        height: 1.7,
                      ),
                    ),
                  ),
                  const SizedBox(height: Space.xl),
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.raised,
                          borderRadius: Radii.controlAll,
                          border: Border.all(color: AppColors.lineAccent),
                        ),
                        child: Text(
                          t['name']!.characters.first,
                          style: AppType.mono(
                            size: 12,
                            color: AppColors.accentDim,
                            weight: FontWeight.w700,
                            tracking: 0,
                          ),
                        ),
                      ),
                      const SizedBox(width: Space.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t['name']!,
                            style: AppType.body(
                              size: 13,
                              color: AppColors.textHi,
                              weight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                          Text(
                            t['role']!.toUpperCase(),
                            style: AppType.label(
                              size: 8.5,
                              color: AppColors.textLo,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
