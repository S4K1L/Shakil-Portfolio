import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// A single readout: big display figure, mono caption, hairline rule.
///
/// The landing page and the about page each had their own private stat-card
/// class rendering the same three fields with different padding, radius and
/// fill. This is the one implementation.
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.stat, this.compact = false});

  /// Expects `value` (num or String), `suffix` (String) and `label` (String).
  final Map<String, dynamic> stat;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? Space.lg : Space.xl - 4,
        vertical: compact ? Space.md : Space.lg,
      ),
      decoration: const BoxDecoration(
        border: Border(
          left: BorderSide(color: AppColors.lineAccent, width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${stat['value']}',
                style: AppType.display(
                  size: compact ? 26 : 34,
                  weight: FontWeight.w700,
                  height: 1,
                ),
              ),
              if ((stat['suffix'] as String?)?.isNotEmpty ?? false)
                Padding(
                  padding: const EdgeInsets.only(top: 2, left: 1),
                  child: Text(
                    stat['suffix'] as String,
                    style: AppType.display(
                      size: compact ? 15 : 19,
                      color: AppColors.signal,
                      weight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.sm),
          Text(
            (stat['label'] as String).toUpperCase(),
            style: AppType.label(size: 9, color: AppColors.textLo),
          ),
        ],
      ),
    );
  }
}
