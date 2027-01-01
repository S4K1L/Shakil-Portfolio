import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/hover.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  @override
  void initState() {
    super.initState();
    PaintingBinding.instance.systemFonts.addListener(_remeasure);
  }

  @override
  void dispose() {
    PaintingBinding.instance.systemFonts.removeListener(_remeasure);
    super.dispose();
  }

  /// Web fonts arrive after the first layout, and wider text can wrap onto
  /// another line, so the rows have to be measured again.
  void _remeasure() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final tiles = PersonalData.instance.serviceTiles;
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final cols = Breaks.phone(w) ? 1 : (Breaks.navCollapsed(w) ? 2 : 4);
    final minH =
        Breaks.phone(w) ? 300.0 : (Breaks.navCollapsed(w) ? 360.0 : 560.0);

    return Padding(
      padding: EdgeInsets.fromLTRB(
          narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            children: [
              const Reveal(
                child: SectionHead(
                  label: 'What I do',
                  lines: [
                    [Seg('Four things')],
                    [Seg('I'), Seg('love', hl: true), Seg('doing.')],
                  ],
                ),
              ),
              // A Table sizes each row from its cells' real layout. The
              // intrinsic-height estimate came up short once chips wrapped.
              Table(
                // Deliberately not const: a new instance on each rebuild makes
                // the table lay its rows out again.
                // ignore: prefer_const_constructors
                defaultColumnWidth: FlexColumnWidth(),
                defaultVerticalAlignment:
                    TableCellVerticalAlignment.intrinsicHeight,
                children: [
                  for (var r = 0; r < tiles.length; r += cols)
                    TableRow(
                      children: [
                        for (var k = 0; k < cols; k++)
                          r + k < tiles.length
                              ? Padding(
                                  padding: EdgeInsets.only(
                                    left: k > 0 ? 6 : 0,
                                    right: k < cols - 1 ? 6 : 0,
                                    top: r > 0 ? 12 : 0,
                                  ),
                                  child: Reveal(
                                    delay: Duration(milliseconds: 90 * k),
                                    child: _Tile(
                                      tile: tiles[r + k],
                                      index: r + k,
                                      minHeight: minH,
                                      w: w,
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.tile,
    required this.index,
    required this.minHeight,
    required this.w,
  });

  final Map<String, dynamic> tile;
  final int index;
  final double minHeight;
  final double w;

  @override
  Widget build(BuildContext context) {
    final bg = AppColors.tone(tile['tone'] as int);
    final dark = AppColors.isDarkTone(bg);
    final fg = dark ? Colors.white : AppColors.ink;
    final chip = dark ? const Color(0x42FFFFFF) : const Color(0x80FFFFFF);

    return Hover(
      builder: (_, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: kEaseOut,
        transform: Matrix4.translationValues(0, hovered ? -6 : 0, 0),
        constraints: BoxConstraints(minHeight: minHeight),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Shot(
              image: tile['image'] as String,
              source: tile['source'] as String,
              hovered: hovered,
              phase: index / 4,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 22, 12, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '0${index + 1}',
                    style: AppType.sans(13,
                        color: fg.withValues(alpha: .7),
                        weight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tile['title'] as String,
                    style: AppType.display(clampVw(w, 40, 3.2, 54),
                        color: fg, height: .95),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tile['text'] as String,
                    style: AppType.sans(16,
                        color: fg.withValues(alpha: .85), height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  for (final (i, point)
                      in (tile['points'] as List<String>).indexed)
                    Reveal(
                      delay: Duration(milliseconds: 250 + 140 * i),
                      offset: .4,
                      child: _Point(text: point, color: fg, hovered: hovered),
                    ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final it in tile['items'] as List<String>)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 11, vertical: 7),
                          decoration: BoxDecoration(
                            color: chip,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            it,
                            style: AppType.sans(13,
                                color: fg, weight: FontWeight.w500),
                          ),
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

class _Point extends StatelessWidget {
  const _Point(
      {required this.text, required this.color, required this.hovered});

  final String text;
  final Color color;
  final bool hovered;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The dash stretches while the tile is hovered.
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: kEaseOut,
            width: hovered ? 16 : 8,
            height: 2,
            margin: const EdgeInsets.only(top: 9, right: 8),
            color: color,
          ),
          Expanded(
            child: Text(
              text,
              style: AppType.sans(14, color: color, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

/// Project screenshot that drifts slowly and zooms while the tile is hovered.
class _Shot extends StatefulWidget {
  const _Shot({
    required this.image,
    required this.source,
    required this.hovered,
    required this.phase,
  });

  final String image;
  final String source;
  final bool hovered;

  /// Offsets each tile's drift so they don't move in step.
  final double phase;

  @override
  State<_Shot> createState() => _ShotState();
}

class _ShotState extends State<_Shot> with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Stay still for visitors who ask their system for reduced motion.
    if (MediaQuery.disableAnimationsOf(context)) {
      _drift.stop();
    } else if (!_drift.isAnimating) {
      _drift.repeat();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 190,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedScale(
              scale: widget.hovered ? 1.1 : 1,
              duration: const Duration(milliseconds: 900),
              curve: kEaseOut,
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _drift,
                  builder: (_, child) {
                    final a = (_drift.value + widget.phase) * 2 * math.pi;
                    return Transform.translate(
                      offset: Offset(6 * math.cos(a), 8 * math.sin(a)),
                      child: Transform.scale(scale: 1.12, child: child),
                    );
                  },
                  child: Image.asset(
                    widget.image,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10,
              bottom: 10,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'From ${widget.source}',
                  style: AppType.sans(12,
                      color: Colors.white, weight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
