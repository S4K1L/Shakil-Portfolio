import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import 'display_lines.dart';

/// Section label + huge Gloock title, with an optional right-hand column
/// (filter chips or a one-line blurb). Mirrors `.sec-head`.
class SectionHead extends StatelessWidget {
  const SectionHead({
    super.key,
    required this.label,
    required this.lines,
    this.trailing,
    this.blk = AppColors.c2,
  });

  final String label;
  final List<List<Seg>> lines;
  final Widget? trailing;
  final Color blk;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final size = narrow
        ? (w * .12).clamp(44.0, 80.0)
        : clampVw(w, 48, 7, 112);
    final title = DisplayLines(lines: lines, size: size, blk: blk);
    final labelText = Text(label, style: AppType.sans(16, color: AppColors.dim));

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 6 : 10, 0, narrow ? 6 : 10, narrow ? 32 : 48),
      child: narrow || trailing == null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                labelText,
                const SizedBox(height: 18),
                title,
                if (trailing != null) ...[
                  const SizedBox(height: 18),
                  trailing!,
                ],
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                labelText,
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: title),
                    const SizedBox(width: 40),
                    trailing!,
                  ],
                ),
              ],
            ),
    );
  }
}
