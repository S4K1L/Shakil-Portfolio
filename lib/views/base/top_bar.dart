import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  final VoidCallback? onIconTap;
  const TopBar({super.key, this.onIconTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 760;

    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.35),
        border: Border(
          bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.08), width: 1),
        ),
      ),
      child: Row(
        children: [
          // macOS-style window dots
          Row(
            children: [
              _dot(const Color(0xFFFF5F56)),
              const SizedBox(width: 6),
              _dot(const Color(0xFFFFBD2E)),
              const SizedBox(width: 6),
              _dot(const Color(0xFF27C93F)),
            ],
          ),
          const SizedBox(width: 18),
          Row(
            children: [
              const Icon(Icons.terminal_rounded,
                  size: 14, color: Colors.greenAccent),
              const SizedBox(width: 6),
              Text(
                isMobile ? "shakil@os" : "shakil@os ~ / portfolio",
                style: const TextStyle(
                  fontSize: 12,
                  fontFamily: "monospace",
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (!isMobile) ...[
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: Colors.greenAccent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              "LIVE",
              style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 10,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 14),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Image.asset(
              "assets/images/bd.png",
              height: 18,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(Color c) => Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      );
}
