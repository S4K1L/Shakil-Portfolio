import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import 'hover.dart';

enum PillStyle { dark, ghost }

/// The reference's `.btn` / `.talk`: a pill that tints on hover and lifts 1px.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.trailing,
    this.style = PillStyle.dark,
    this.height = 52,
    this.hPad = 24,
    this.fontSize = 16,
    this.hoverColor = AppColors.c2,
    this.gap = 10,
    this.lift = true,
  });

  final String label;
  final String? trailing;
  final VoidCallback onTap;
  final PillStyle style;
  final double height;
  final double hPad;
  final double fontSize;
  final Color hoverColor;
  final double gap;
  final bool lift;

  @override
  Widget build(BuildContext context) {
    final dark = style == PillStyle.dark;
    return Hover(
      onTap: onTap,
      builder: (context, hovered) {
        final bg = dark
            ? (hovered ? hoverColor : AppColors.ink)
            : (hovered ? Colors.white : const Color(0xBFFFFFFF));
        final fg = dark ? Colors.white : AppColors.ink;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: kEaseOut,
          height: height,
          padding: EdgeInsets.symmetric(horizontal: hPad),
          transform: Matrix4.translationValues(
            0,
            hovered && lift && dark ? -1 : 0,
            0,
          ),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999),
          ),
          // Shrinks the label instead of overflowing on very narrow screens.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: AppType.sans(fontSize,
                      color: fg, weight: FontWeight.w600),
                ),
                if (trailing != null) ...[
                  SizedBox(width: gap),
                  Text(
                    trailing!,
                    style: AppType.sans(fontSize,
                        color: fg, weight: FontWeight.w600),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
