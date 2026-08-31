import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import 'hud_panel.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key, required this.education});

  final List<Map<String, String>> education;

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);

    return Column(
      children: [
        for (final edu in education)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.md),
            child: HudPanel(
              interactive: true,
              lift: 3,
              padding: const EdgeInsets.all(Space.xl),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.school_outlined,
                    size: 20,
                    color: AppColors.accentDim,
                  ),
                  const SizedBox(width: Space.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          edu['degree']!,
                          style: AppType.display(
                            size: 19,
                            weight: FontWeight.w600,
                            tracking: -0.3,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(edu['institute']!, style: AppType.body(size: 13.5)),
                        if (compact) ...[
                          const SizedBox(height: Space.sm),
                          _GradChip(text: edu['grad']!),
                        ],
                      ],
                    ),
                  ),
                  if (!compact) ...[
                    const SizedBox(width: Space.md),
                    _GradChip(text: edu['grad']!),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _GradChip extends StatelessWidget {
  const _GradChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text.replaceFirst('Expected Graduation: ', '').toUpperCase(),
        style: AppType.label(size: 9, color: AppColors.signal),
      );
}
