import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/page_scope.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';

const _lines = [
  [Seg('From hello')],
  [Seg('to'), Seg('launch', hl: true), Seg('.', punct: true)],
];

/// "How we'll work": on desktop the section pins to the viewport while the
/// scroll position drives the cards sideways; on small screens it is a plain
/// vertical list.
class ProcessSection extends StatefulWidget {
  const ProcessSection({super.key});

  @override
  State<ProcessSection> createState() => _ProcessSectionState();
}

class _ProcessSectionState extends State<ProcessSection> {
  final _outer = GlobalKey();
  static const _dotTones = [5, 6, 2, 1];

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final size = MediaQuery.sizeOf(context);
    final w = size.width;
    final h = size.height;
    final narrow = Breaks.tablet(w);

    Widget card(int i, {required bool mobile, required double width}) =>
        _StepCard(
          title: data.process[i]['title']!,
          desc: data.process[i]['desc']!,
          out: data.processOutputs[i],
          dot: AppColors.tone(_dotTones[i]),
          mobile: mobile,
          width: width,
        );

    if (narrow) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 90, 16, 0),
        child: Column(
          children: [
            const Reveal(
              child: SectionHead(label: "How we'll work", lines: _lines),
            ),
            for (var i = 0; i < data.process.length; i++)
              Padding(
                padding: EdgeInsets.only(bottom: i < 3 ? 12 : 0),
                child: Reveal(
                  child: SizedBox(
                    width: double.infinity,
                    child: card(i, mobile: true, width: double.infinity),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    final scroll = PageScope.maybeOf(context);
    final cardW = math.min(460.0, w * .34);
    final padL = math.max(0.0, w * .5 - 800);
    final trackW = padL + 24 + 4 * cardW + 3 * 12 + 24;
    final shift = math.max(0.0, trackW - w);
    final vh = math.max(h, 640.0);

    Widget bar() => AnimatedBuilder(
          animation: scroll ?? const AlwaysStoppedAnimation(0),
          builder: (_, __) {
            final p = _progress(_outer, shift);
            return Container(
              width: 220,
              height: 6,
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: const Color(0x14141414),
                borderRadius: BorderRadius.circular(3),
              ),
              clipBehavior: Clip.antiAlias,
              child: FractionallySizedBox(
                widthFactor: p,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.c5,
                        AppColors.c6,
                        AppColors.c2,
                        AppColors.c1,
                      ],
                    ),
                  ),
                  child: SizedBox.expand(),
                ),
              ),
            );
          },
        );

    final content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SectionHead(
                label: "How we'll work",
                lines: _lines,
                trailing: shift > 0 ? bar() : null,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 380,
          width: w,
          child: ClipRect(
            child: Flow(
              delegate: _TrackDelegate(
                repaint: scroll,
                outer: _outer,
                shift: shift,
                trackW: math.max(trackW, w),
              ),
              children: [
                Padding(
                  padding: EdgeInsets.only(left: padL + 24),
                  child: Row(
                    children: [
                      for (var i = 0; i < data.process.length; i++) ...[
                        if (i > 0) const SizedBox(width: 12),
                        SizedBox(
                          width: cardW,
                          height: 380,
                          child: card(i, mobile: false, width: cardW),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return SizedBox(
      key: _outer,
      height: vh + shift,
      width: w,
      child: Flow(
        delegate: _StickyDelegate(
          repaint: scroll,
          outer: _outer,
          shift: shift,
        ),
        children: [content],
      ),
    );
  }
}

/// 0..1 progress of the pinned section, from its position on screen.
double _progress(GlobalKey outer, double shift) {
  if (shift <= 0) return 0;
  final box = outer.currentContext?.findRenderObject() as RenderBox?;
  if (box == null || !box.attached || !box.hasSize) return 0;
  final top = box.localToGlobal(Offset.zero).dy;
  return (-top / shift).clamp(0.0, 1.0);
}

class _StickyDelegate extends FlowDelegate {
  _StickyDelegate({super.repaint, required this.outer, required this.shift});

  final GlobalKey outer;
  final double shift;

  @override
  Size getSize(BoxConstraints constraints) => constraints.biggest;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints c) =>
      BoxConstraints.tightFor(width: c.maxWidth, height: c.maxHeight - shift);

  @override
  void paintChildren(FlowPaintingContext context) {
    final box = outer.currentContext?.findRenderObject() as RenderBox?;
    var dy = 0.0;
    if (box != null && box.attached && box.hasSize) {
      dy = (-box.localToGlobal(Offset.zero).dy).clamp(0.0, shift);
    }
    context.paintChild(0, transform: Matrix4.translationValues(0, dy, 0));
  }

  @override
  bool shouldRepaint(_StickyDelegate old) => old.shift != shift;

  @override
  bool shouldRelayout(_StickyDelegate old) => old.shift != shift;
}

class _TrackDelegate extends FlowDelegate {
  _TrackDelegate({
    super.repaint,
    required this.outer,
    required this.shift,
    required this.trackW,
  });

  final GlobalKey outer;
  final double shift;
  final double trackW;

  @override
  Size getSize(BoxConstraints constraints) => constraints.biggest;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints c) =>
      BoxConstraints.tightFor(width: trackW, height: c.maxHeight);

  @override
  void paintChildren(FlowPaintingContext context) {
    final p = _progress(outer, shift);
    context.paintChild(0, transform: Matrix4.translationValues(-p * shift, 0, 0));
  }

  @override
  bool shouldRepaint(_TrackDelegate old) =>
      old.shift != shift || old.trackW != trackW;

  @override
  bool shouldRelayout(_TrackDelegate old) =>
      old.shift != shift || old.trackW != trackW;
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.title,
    required this.desc,
    required this.out,
    required this.dot,
    required this.mobile,
    required this.width,
  });

  final String title;
  final String desc;
  final String out;
  final Color dot;
  final bool mobile;
  final double width;

  @override
  Widget build(BuildContext context) {
    final body = <Widget>[
      Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: dot,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
            bottomRight: Radius.circular(28),
            bottomLeft: Radius.circular(8),
          ),
        ),
      ),
      if (mobile) const SizedBox(height: 28) else const Spacer(),
      if (!mobile) const SizedBox(height: 40),
      Text(title, style: AppType.display(mobile ? 36 : 44, height: 1)),
      const SizedBox(height: 10),
      Text(desc, style: AppType.sans(16, color: AppColors.dim, height: 1.55)),
      const SizedBox(height: 22),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 16),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: Text(out, style: AppType.sans(14, weight: FontWeight.w500)),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        mainAxisSize: mobile ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: body,
      ),
    );
  }
}
