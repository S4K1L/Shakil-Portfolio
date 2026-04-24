// lib/views/base/faq_section.dart
import 'package:flutter/material.dart';

class FaqSection extends StatefulWidget {
  final List<Map<String, String>> items;
  const FaqSection({super.key, required this.items});

  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  int _open = 0;

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return Column(
      children: List.generate(widget.items.length, (i) {
        final item = widget.items[i];
        final isOpen = i == _open;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => setState(() => _open = isOpen ? -1 : i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white
                      .withValues(alpha: isOpen ? 0.04 : 0.02),
                  border: Border.all(
                      color: accent.withValues(alpha: isOpen ? 0.9 : 0.3)),
                  boxShadow: isOpen
                      ? [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.18),
                            blurRadius: 18,
                            spreadRadius: 1,
                          ),
                        ]
                      : [],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isOpen
                              ? Icons.remove_circle_outline
                              : Icons.add_circle_outline,
                          color: accent,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item["q"] ?? "",
                            style: TextStyle(
                              color: isOpen ? accent : Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                    AnimatedCrossFade(
                      firstChild: const SizedBox.shrink(),
                      secondChild: Padding(
                        padding:
                            const EdgeInsets.only(top: 12, left: 30, right: 6),
                        child: Text(
                          item["a"] ?? "",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13.5,
                            height: 1.6,
                          ),
                        ),
                      ),
                      crossFadeState: isOpen
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 220),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
