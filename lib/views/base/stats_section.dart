// lib/views/base/stats_section.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:s4k1l/views/base/animated_counter.dart';

class StatsSection extends StatelessWidget {
  final List<Map<String, dynamic>> stats;

  const StatsSection({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.greenAccent.withValues(alpha: 0.06),
            Colors.white.withValues(alpha: 0.015),
          ],
        ),
        border:
            Border.all(color: Colors.greenAccent.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.greenAccent.withValues(alpha: 0.08),
            blurRadius: 24,
            spreadRadius: 1,
          ),
        ],
      ),
      child: LayoutBuilder(builder: (context, c) {
        final isMobile = c.maxWidth < 660;
        const spacing = 16.0;
        final itemWidth = isMobile
            ? (c.maxWidth - spacing) / 2
            : (c.maxWidth - spacing * (stats.length - 1)) / stats.length;
        return Wrap(
          alignment: WrapAlignment.center,
          runSpacing: spacing,
          spacing: spacing,
          children: [
            for (int i = 0; i < stats.length; i++)
              SizedBox(
                width: itemWidth,
                child: FadeInUp(
                  delay: Duration(milliseconds: 120 * i),
                  child: AnimatedCounter(
                    value: stats[i]["value"] as int,
                    suffix: stats[i]["suffix"] as String,
                    label: stats[i]["label"] as String,
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
