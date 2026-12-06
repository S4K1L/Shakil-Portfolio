import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// One run of display text inside a line.
class Seg {
  const Seg(this.text, {this.hl = false, this.mark = false, this.punct = false});

  /// Trailing punctuation that tucks up against the previous run.
  final bool punct;

  /// Drawn on a solid block (the reference's `.blk`).
  final bool hl;

  /// Drawn with a lime highlighter stripe underneath (`.mark`).
  final bool mark;
  final String text;
}

/// Gloock headline built from lines of [Seg]s: the reference's `.hl` rows.
class DisplayLines extends StatelessWidget {
  const DisplayLines({
    super.key,
    required this.lines,
    required this.size,
    this.height = .95,
    this.color = AppColors.ink,
    this.blk = AppColors.c2,
    this.wrap = false,
  });

  final List<List<Seg>> lines;
  final double size;
  final double height;
  final Color color;
  final Color blk;

  /// `white-space: normal; flex-wrap: wrap` (the contact headline).
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    final style = AppType.display(size, height: height, color: color);
    final gap = size * .2;

    Widget item(Seg s) {
      if (s.hl) {
        return Container(
          padding: EdgeInsets.fromLTRB(size * .18, 0, size * .18, size * .05),
          decoration: BoxDecoration(
            color: blk,
            borderRadius: BorderRadius.circular(size * .2),
          ),
          child: Text(s.text, style: style.copyWith(color: Colors.white)),
        );
      }
      if (s.mark) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: -size * .05,
              right: -size * .06,
              bottom: size * .08,
              height: size * .36,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.c3,
                  borderRadius: BorderRadius.circular(size * .08),
                ),
              ),
            ),
            Text(s.text, style: style),
          ],
        );
      }
      return Text(s.text, style: style);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < lines.length; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : size * .06),
            child: wrap
                ? Wrap(
                    spacing: gap,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: _wrapItems(lines[i], item),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      for (var j = 0; j < lines[i].length; j++) ...[
                        if (j > 0 && !lines[i][j].punct) SizedBox(width: gap),
                        item(lines[i][j]),
                      ],
                    ],
                  ),
          ),
      ],
    );
  }

  /// For wrapping lines, glue punctuation to the run before it.
  List<Widget> _wrapItems(List<Seg> line, Widget Function(Seg) item) {
    final out = <Widget>[];
    for (var j = 0; j < line.length; j++) {
      if (j + 1 < line.length && line[j + 1].punct) {
        out.add(Row(mainAxisSize: MainAxisSize.min, children: [item(line[j]), item(line[j + 1])]));
        j++;
      } else {
        out.add(item(line[j]));
      }
    }
    return out;
  }
}
