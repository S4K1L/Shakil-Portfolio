import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Section heading: an indexed mono eyebrow above a solid display title.
///
/// The title is deliberately *not* gradient-filled. Previously every heading,
/// name, stat and avatar carried the same indigo→mint gradient, which flattened
/// the hierarchy — when everything is emphasised, nothing is. Here the accent
/// lands on one word via [highlight], and the gradient is spent elsewhere.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.index,
    required this.eyebrow,
    required this.title,
    this.highlight,
    this.subtitle,
    this.accent = AppColors.accent,
  });

  /// Section number, rendered as a zero-padded mono index (`01`, `02`, …).
  final int index;

  final String eyebrow;
  final String title;

  /// Trailing fragment of the heading, coloured with [accent].
  final String? highlight;

  final String? subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              index.toString().padLeft(2, '0'),
              style: AppType.mono(
                size: 11,
                color: accent,
                weight: FontWeight.w700,
              ),
            ),
            Container(
              width: 28,
              height: Lines.hair,
              margin: const EdgeInsets.symmetric(horizontal: Space.md),
              color: AppColors.lineHi,
            ),
            Text(
              eyebrow.toUpperCase(),
              style: AppType.label(size: 10, color: AppColors.textLo),
            ),
          ],
        ),
        const SizedBox(height: Space.lg),
        RichText(
          text: TextSpan(
            style: AppType.display(size: compact ? 30 : 46),
            children: [
              TextSpan(text: title),
              if (highlight != null)
                TextSpan(
                  text: ' $highlight',
                  style: TextStyle(color: accent),
                ),
            ],
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: Space.md),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              subtitle!,
              style: AppType.body(size: compact ? 13.5 : 15),
            ),
          ),
        ],
      ],
    );
  }
}
