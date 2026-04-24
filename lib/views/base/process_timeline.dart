// lib/views/base/process_timeline.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class ProcessTimeline extends StatelessWidget {
  final List<Map<String, String>> steps;
  const ProcessTimeline({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final accent = Colors.greenAccent.shade400;
    final isMobile = width < 860;

    if (isMobile) {
      return Column(
        children: List.generate(steps.length, (i) {
          final s = steps[i];
          return FadeInLeft(
            delay: Duration(milliseconds: 100 * i),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _StepCard(
                step: s["step"] ?? "",
                title: s["title"] ?? "",
                desc: s["desc"] ?? "",
                accent: accent,
              ),
            ),
          );
        }),
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(steps.length, (i) {
          final s = steps[i];
          return Expanded(
            child: FadeInUp(
              delay: Duration(milliseconds: 100 * i),
              child: Padding(
                padding: EdgeInsets.only(right: i == steps.length - 1 ? 0 : 14),
                child: _StepCard(
                  step: s["step"] ?? "",
                  title: s["title"] ?? "",
                  desc: s["desc"] ?? "",
                  accent: accent,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _StepCard extends StatefulWidget {
  final String step;
  final String title;
  final String desc;
  final Color accent;

  const _StepCard({
    required this.step,
    required this.title,
    required this.desc,
    required this.accent,
  });

  @override
  State<_StepCard> createState() => _StepCardState();
}

class _StepCardState extends State<_StepCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: _hover
              ? widget.accent.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: 0.03),
          border: Border.all(
            color: widget.accent
                .withValues(alpha: _hover ? 0.9 : 0.3),
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: widget.accent.withValues(alpha: 0.25),
                    blurRadius: 20,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.step,
              style: TextStyle(
                color: widget.accent,
                fontSize: 34,
                fontFamily: "monospace",
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.desc,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
