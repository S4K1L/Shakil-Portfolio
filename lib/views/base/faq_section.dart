import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Accordion FAQ. Rows are separated by hairlines rather than boxed into
/// cards — a list of questions should read as a list, not as five panels.
class FaqSection extends StatefulWidget {
  const FaqSection({super.key, required this.items});

  final List<Map<String, String>> items;

  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  int _open = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < widget.items.length; i++)
          _FaqRow(
            index: i,
            item: widget.items[i],
            open: i == _open,
            onTap: () => setState(() => _open = i == _open ? -1 : i),
          ),
      ],
    );
  }
}

class _FaqRow extends StatefulWidget {
  const _FaqRow({
    required this.index,
    required this.item,
    required this.open,
    required this.onTap,
  });

  final int index;
  final Map<String, String> item;
  final bool open;
  final VoidCallback onTap;

  @override
  State<_FaqRow> createState() => _FaqRowState();
}

class _FaqRowState extends State<_FaqRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.open || _hover;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.lg + 2,
          ),
          decoration: BoxDecoration(
            color: widget.open ? AppColors.card : Colors.transparent,
            border: const Border(
              bottom: BorderSide(color: AppColors.line),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '0${widget.index + 1}',
                    style: AppType.mono(
                      size: 10,
                      color: widget.open
                          ? AppColors.signal
                          : AppColors.textLo,
                    ),
                  ),
                  const SizedBox(width: Space.lg),
                  Expanded(
                    child: Text(
                      widget.item['q']!,
                      style: AppType.display(
                        size: 15.5,
                        color: lit ? AppColors.textHi : AppColors.textMid,
                        weight: FontWeight.w600,
                        tracking: -0.2,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  AnimatedRotation(
                    duration: Motion.fast,
                    turns: widget.open ? 0.125 : 0,
                    child: Icon(
                      Icons.add_rounded,
                      size: 18,
                      color: lit ? AppColors.signal : AppColors.textLo,
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                duration: Motion.fast,
                sizeCurve: Motion.out,
                crossFadeState: widget.open
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: const SizedBox(width: double.infinity),
                secondChild: Padding(
                  padding: const EdgeInsets.only(
                    top: Space.md,
                    left: 34,
                    right: Space.xl,
                  ),
                  child: Text(
                    widget.item['a']!,
                    style: AppType.body(size: 13.5, height: 1.7),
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
