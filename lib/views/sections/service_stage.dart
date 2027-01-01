import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// The coloured panel that acts out one service. Every scene is drawn on a
/// fixed [size] canvas and scaled to fit, so it cannot overflow at any width.
class ServiceStage extends StatelessWidget {
  const ServiceStage({super.key, required this.index, required this.tone});

  static const size = Size(520, 480);

  final int index;
  final int tone;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: kEaseOut,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.tone(tone),
        borderRadius: BorderRadius.circular(26),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        switchInCurve: kEaseOut,
        child: FittedBox(
          key: ValueKey(index),
          child: SizedBox.fromSize(size: size, child: _Loop(index: index)),
        ),
      ),
    );
  }
}

class _Loop extends StatefulWidget {
  const _Loop({required this.index});

  final int index;

  @override
  State<_Loop> createState() => _LoopState();
}

class _LoopState extends State<_Loop> with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // With reduced motion, rest on a frame where each scene is complete.
    if (MediaQuery.disableAnimationsOf(context)) {
      _t.value = .9;
    } else if (!_t.isAnimating) {
      _t.repeat();
    }
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _t,
        builder: (_, __) => switch (widget.index) {
          0 => _mobile(_t.value),
          1 => _api(_t.value),
          2 => _chat(_t.value),
          _ => _motion(_t.value),
        },
      ),
    );
  }
}

Widget _card({required Widget child, Color color = AppColors.paper}) =>
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              color: Color(0x2E111216), blurRadius: 24, offset: Offset(0, 12)),
        ],
      ),
      child: child,
    );

// ── Mobile apps: two handsets drifting in counter-phase ────────────────────

Widget _mobile(double t) {
  final bob = 12 * math.sin(t * 2 * math.pi);

  Widget phone(String asset, double angle) => Transform.rotate(
        angle: angle,
        child: Container(
          width: 196,
          height: 396,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(34),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x4D111216),
                  blurRadius: 32,
                  offset: Offset(0, 18)),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(27),
            child: Image.asset(asset, fit: BoxFit.cover),
          ),
        ),
      );

  Widget tag(String label) => _card(
        child: Text(label, style: AppType.sans(15, weight: FontWeight.w600)),
      );

  return Stack(
    children: [
      Positioned(
          left: 62,
          top: 44 + bob,
          child: phone('assets/projects/mapd.png', -.07)),
      Positioned(
          right: 62,
          top: 44 - bob,
          child: phone('assets/projects/re.png', .07)),
      Positioned(left: 24, bottom: 34 - bob, child: tag('Android')),
      Positioned(right: 30, top: 30 + bob, child: tag('iOS')),
    ],
  );
}

// ── APIs: requests travelling between app, API and data ────────────────────

Widget _api(double t) {
  const calls = [
    ('GET', '/products', '200 OK'),
    ('POST', '/orders', '201 Created'),
    ('WS', '/live', 'connected'),
  ];

  Widget node(String label, IconData icon) => SizedBox(
        width: 128,
        height: 112,
        child: _card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: AppColors.ink),
              const SizedBox(height: 8),
              Text(label, style: AppType.sans(14, weight: FontWeight.w600)),
            ],
          ),
        ),
      );

  return Stack(
    children: [
      Positioned.fill(child: CustomPaint(painter: _Packets(t))),
      Positioned(left: 24, top: 70, child: node('App', Icons.phone_iphone)),
      Positioned(left: 196, top: 70, child: node('API', Icons.sync_alt)),
      Positioned(
          right: 24, top: 70, child: node('Data', Icons.storage_rounded)),
      Positioned(
        left: 24,
        right: 24,
        top: 232,
        child: _card(
          color: AppColors.ink,
          child: Column(
            children: [
              for (final (i, call) in calls.indexed)
                Opacity(
                  opacity: t > .12 + i * .24 ? 1 : .15,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 62,
                          child: Text(call.$1,
                              style: AppType.mono(16, color: AppColors.c5)),
                        ),
                        Expanded(
                          child: Text(call.$2,
                              style: AppType.mono(16, color: Colors.white)),
                        ),
                        Text(call.$3,
                            style: AppType.mono(16, color: AppColors.c3)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

class _Packets extends CustomPainter {
  const _Packets(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    const y = 126.0;
    final line = Paint()
      ..color = const Color(0x8CFFFFFF)
      ..strokeWidth = 3;
    canvas.drawLine(const Offset(152, y), const Offset(368, y), line);
    final dot = Paint()..color = Colors.white;
    for (final (from, to) in const [(152.0, 196.0), (324.0, 368.0)]) {
      final out = (t * 4) % 1;
      canvas.drawCircle(Offset(from + (to - from) * out, y), 7, dot);
    }
  }

  @override
  bool shouldRepaint(_Packets old) => old.t != t;
}

// ── AI: a question, a pause, then an answer typing itself out ──────────────

Widget _chat(double t) {
  const question = 'What is a crypto wallet?';
  const answer =
      'An app or device that holds the keys to your coins, so you can send and receive them.';
  final typed = (answer.length * ((t - .38) / .42).clamp(0, 1)).round();

  Widget bubble(Widget child, {required bool mine}) => Align(
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: _card(
            color: mine ? AppColors.ink : AppColors.paper,
            child: child,
          ),
        ),
      );

  return Padding(
    padding: const EdgeInsets.all(40),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Opacity(
          opacity: t > .06 ? 1 : 0,
          child: bubble(
            mine: true,
            Text(question, style: AppType.sans(20, color: Colors.white)),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 170,
          child: Align(
            alignment: Alignment.topLeft,
            child: t < .18
                ? null
                : bubble(
                    mine: false,
                    typed == 0
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (var i = 0; i < 3; i++)
                                Container(
                                  width: 10,
                                  height: 10,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 3, vertical: 7),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.ink.withValues(
                                      alpha:
                                          .25 + .6 * math.sin(t * 60 - i).abs(),
                                    ),
                                  ),
                                ),
                            ],
                          )
                        : Text(answer.substring(0, typed),
                            style: AppType.sans(20, height: 1.45)),
                  ),
          ),
        ),
      ],
    ),
  );
}

// ── UI & motion: this site's own easing curve, plotted and in use ──────────

Widget _motion(double t) {
  // Run for two thirds of the loop, then hold at the end.
  final x = (t * 1.5).clamp(0.0, 1.0);
  final y = kEaseOut.transform(x);

  return Padding(
    padding: const EdgeInsets.all(36),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: _card(
            child: CustomPaint(painter: _CurvePlot(x)),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 64,
          child: _card(
            color: AppColors.ink,
            child: Align(
              alignment: Alignment(-1 + 2 * y, 0),
              child: Container(
                width: 56,
                decoration: BoxDecoration(
                  color: AppColors.c3,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text('cubic-bezier(.2, .8, .2, 1)',
            textAlign: TextAlign.center, style: AppType.mono(16)),
      ],
    ),
  );
}

class _CurvePlot extends CustomPainter {
  const _CurvePlot(this.x);

  final double x;

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(double v) =>
        Offset(v * size.width, size.height * (1 - kEaseOut.transform(v)));

    final grid = Paint()
      ..color = AppColors.line
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final gx = size.width * i / 4, gy = size.height * i / 4;
      canvas.drawLine(Offset(gx, 0), Offset(gx, size.height), grid);
      canvas.drawLine(Offset(0, gy), Offset(size.width, gy), grid);
    }
    final path = Path()..moveTo(0, size.height);
    for (var i = 1; i <= 60; i++) {
      final p = at(i / 60);
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..color = AppColors.ink,
    );
    canvas.drawCircle(at(x), 10, Paint()..color = AppColors.c2);
  }

  @override
  bool shouldRepaint(_CurvePlot old) => old.x != x;
}
