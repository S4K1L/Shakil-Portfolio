import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/cursor_note.dart';
import '../widgets/display_lines.dart';
import '../widgets/reveal.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final titleSize = narrow ? (w * .12).clamp(44.0, 80.0) : clampVw(w, 48, 7, 112);

    final photo = _Photo(narrow: narrow);

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About me', style: AppType.sans(16, color: AppColors.dim)),
        const SizedBox(height: 12),
        DisplayLines(
          size: titleSize,
          lines: const [
            [Seg("Hello, I'm")],
            [Seg('Shakil.')],
          ],
        ),
        const SizedBox(height: 26),
        Text(
          data.aboutLead,
          style: AppType.sans(
            clampVw(w, 19, 1.5, 24),
            color: AppColors.deep,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 34),
        _Facts(facts: data.aboutFacts, narrow: narrow),
        const SizedBox(height: 30),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < data.aboutTools.length; i++)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.cycle(i),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      data.aboutTools[i],
                      style: AppType.sans(14, weight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 16 : 24, narrow ? 90 : 130, narrow ? 16 : 24, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Reveal(
            child: narrow
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [photo, const SizedBox(height: 36), main],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 105, child: photo),
                      SizedBox(width: w * .05),
                      Expanded(flex: 100, child: main),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.narrow});

  final bool narrow;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 3 / 2,
      child: LayoutBuilder(
        builder: (context, c) => Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const ColoredBox(color: AppColors.c5),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: c.maxHeight * .94,
                      child: Image.asset(
                        'assets/images/portrait.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.bottomCenter,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: narrow ? null : c.maxHeight * .18,
              bottom: narrow ? -14 : null,
              right: narrow ? 8 : -14,
              child: const CursorNote(
                color: AppColors.c3,
                textColor: AppColors.ink,
                text: 'love this one ♥',
                angle: 4,
                showCursor: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Facts extends StatelessWidget {
  const _Facts({required this.facts, required this.narrow});

  final List<(String, String)> facts;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    Widget cell((String, String) f) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(f.$1, style: AppType.sans(14, color: AppColors.dim, weight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(f.$2, style: AppType.display(narrow ? 19 : 22, height: 1.25, tracking: 0)),
          ],
        );
    return Column(
      children: [
        for (var r = 0; r < facts.length; r += 2)
          Padding(
            padding: EdgeInsets.only(bottom: r + 2 < facts.length ? 18 : 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: cell(facts[r])),
                const SizedBox(width: 24),
                Expanded(
                  child: r + 1 < facts.length ? cell(facts[r + 1]) : const SizedBox(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
