// lib/views/base/section_header.dart
import 'package:flutter/material.dart';
import 'glitch_text.dart';

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;

  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 2,
              color: Colors.greenAccent,
            ),
            const SizedBox(width: 10),
            Text(
              eyebrow.toUpperCase(),
              style: TextStyle(
                color: Colors.greenAccent.shade400,
                fontSize: 12,
                letterSpacing: 3,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GlitchText(
          text: title,
          textStyle: TextStyle(
            fontSize: isMobile ? 28 : 42,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          randomLetterSwitch: true,
          glitchUpDown: true,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              subtitle!,
              style: TextStyle(
                color: Colors.white70,
                fontSize: isMobile ? 13 : 15,
                height: 1.55,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
