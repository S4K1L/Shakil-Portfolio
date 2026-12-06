import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/hover.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = PersonalData.instance.serviceTiles;
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final cols = Breaks.phone(w) ? 1 : (Breaks.navCollapsed(w) ? 2 : 4);
    final minH = Breaks.phone(w) ? 300.0 : (Breaks.navCollapsed(w) ? 360.0 : 460.0);

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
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
              for (var r = 0; r < tiles.length; r += cols)
                Padding(
                  padding: EdgeInsets.only(bottom: r + cols < tiles.length ? 12 : 0),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var k = 0; k < cols; k++) ...[
                          if (k > 0) const SizedBox(width: 12),
                          Expanded(
                            child: r + k < tiles.length
                                ? Reveal(
                                    delay: Duration(milliseconds: 90 * k),
                                    child: _Tile(
                                      tile: tiles[r + k],
                                      minHeight: minH,
                                      w: w,
                                    ),
                                  )
                                : const SizedBox(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.tile, required this.minHeight, required this.w});

  final Map<String, dynamic> tile;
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
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              tile['title'] as String,
              style: AppType.display(clampVw(w, 40, 3.6, 60), color: fg, height: .95),
            ),
            const SizedBox(height: 12),
            Text(
              tile['text'] as String,
              style: AppType.sans(16, color: fg.withValues(alpha: .85), height: 1.5),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final it in tile['items'] as List<String>)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                    decoration: BoxDecoration(
                      color: chip,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      it,
                      style: AppType.sans(13, color: fg, weight: FontWeight.w500),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
