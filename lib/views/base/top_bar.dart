import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Status bar. Reads as a device header: a chamfered monogram, a path
/// breadcrumb, and the availability readout that used to float as a separate
/// pill in the top-right corner of the hero.
class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.availability});

  final String availability;

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);

    return Container(
      height: 54,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? Space.lg : Space.xl,
      ),
      decoration: const BoxDecoration(
        color: Color(0xB30A0C13),
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          const _Monogram(),
          const SizedBox(width: Space.md),
          if (!compact)
            Text(
              'shakil-mahmud / portfolio',
              style: AppType.mono(size: 11, color: AppColors.textLo),
            ),
          const Spacer(),
          if (!compact) ...[
            Text(
              availability.toUpperCase(),
              style: AppType.label(size: 9.5, color: AppColors.textMid),
            ),
            const SizedBox(width: Space.md),
          ],
          Image.asset(
            'assets/images/bd.png',
            height: 14,
            filterQuality: FilterQuality.medium,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _Monogram extends StatelessWidget {
  const _Monogram();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: Grads.brand,
        borderRadius: Radii.controlAll,
      ),
      child: Text(
        'S4',
        style: AppType.mono(
          size: 10.5,
          color: AppColors.background,
          weight: FontWeight.w700,
          tracking: 0,
        ),
      ),
    );
  }
}
