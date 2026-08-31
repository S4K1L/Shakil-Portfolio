import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Continuous tech-stack ticker.
///
/// Time-based rather than frame-based, so it runs at the same speed on 60Hz,
/// 90Hz and 120Hz displays. Set in mono with a hairline rule above and below —
/// a data ribbon, not a boxed card.
class TechMarquee extends StatefulWidget {
  const TechMarquee({
    super.key,
    required this.items,
    this.speed = 16,
    this.reverse = false,
  });

  final List<String> items;

  /// Pixels per second.
  final double speed;
  final bool reverse;

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee>
    with SingleTickerProviderStateMixin {
  final ScrollController _controller = ScrollController();
  late final Ticker _ticker = createTicker(_onTick);
  Duration _last = Duration.zero;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _ticker.start());
  }

  void _onTick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    if (_paused || !_controller.hasClients) return;

    final max = _controller.position.maxScrollExtent;
    if (max <= 0) return;

    // Clamp so a dropped frame or a backgrounded tab doesn't jump the ribbon.
    final delta = widget.speed * dt.clamp(0.0, 0.05);
    var next = _controller.offset + (widget.reverse ? -delta : delta);
    if (next >= max) next = 0;
    if (next < 0) next = max;
    _controller.jumpTo(next);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final looped = [...widget.items, ...widget.items, ...widget.items];

    return MouseRegion(
      onEnter: (_) => _paused = true,
      onExit: (_) => _paused = false,
      child: Container(
        height: 46,
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.line),
            bottom: BorderSide(color: AppColors.line),
          ),
        ),
        child: RepaintBoundary(
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.transparent,
                Colors.black,
                Colors.black,
                Colors.transparent,
              ],
              stops: [0.0, 0.07, 0.93, 1.0],
            ).createShader(rect),
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: looped.length,
              separatorBuilder: (_, __) => const _Tick(),
              itemBuilder: (_, i) => Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                  child: Text(
                    looped[i].toUpperCase(),
                    style: AppType.label(size: 11, color: AppColors.textMid),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tick extends StatelessWidget {
  const _Tick();

  @override
  Widget build(BuildContext context) => const Center(
        child: SizedBox(
          width: Lines.hair,
          height: 10,
          child: ColoredBox(color: AppColors.lineAccent),
        ),
      );
}
