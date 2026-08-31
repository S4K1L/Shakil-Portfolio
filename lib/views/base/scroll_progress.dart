import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// Hairline progress rule tracking [PageController] position.
class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({
    super.key,
    required this.controller,
    required this.pageCount,
  });

  final PageController controller;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: controller,
        builder: (_, __) {
          var progress = 0.0;
          if (controller.hasClients &&
              controller.position.haveDimensions &&
              pageCount > 1) {
            progress = ((controller.page ?? 0) / (pageCount - 1))
                .clamp(0.0, 1.0);
          }
          return SizedBox(
            height: 2,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: AppColors.line),
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progress,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: Grads.brand,
                      boxShadow: [
                        BoxShadow(color: Color(0x8022E7C8), blurRadius: 8),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
