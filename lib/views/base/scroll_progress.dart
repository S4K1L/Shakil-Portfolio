// lib/views/base/scroll_progress.dart
// Slim neon progress bar at the top that tracks PageController progress.

import 'package:flutter/material.dart';

class ScrollProgressBar extends StatelessWidget {
  final PageController controller;
  final int pageCount;
  final Color color;

  const ScrollProgressBar({
    super.key,
    required this.controller,
    required this.pageCount,
    this.color = const Color(0xFF00FF88),
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        double progress = 0;
        if (controller.hasClients &&
            controller.position.haveDimensions &&
            pageCount > 1) {
          final page = controller.page ?? 0;
          progress = (page / (pageCount - 1)).clamp(0.0, 1.0);
        }
        return SizedBox(
          height: 3,
          child: Stack(
            children: [
              Container(
                color: Colors.white.withValues(alpha: 0.04),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      color.withValues(alpha: 0.7),
                      color,
                      Colors.white,
                    ]),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.6),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
