import 'package:flutter/material.dart';
import 'glitch_text.dart';

class BottomNav extends StatelessWidget {
  final int activeIndex;
  final Function(int) onItemTap;

  const BottomNav({
    super.key,
    required this.activeIndex,
    required this.onItemTap,
  });

  static const items = [
    _NavItem(icon: Icons.terminal_rounded, label: "Home"),
    _NavItem(icon: Icons.dashboard_customize_rounded, label: "Projects"),
    _NavItem(icon: Icons.person_outline_rounded, label: "About"),
    _NavItem(icon: Icons.rocket_launch_rounded, label: "Hire Me"),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 520;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(items.length, (index) {
          final isActive = activeIndex == index;
          final item = items[index];
          return Expanded(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => onItemTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isActive
                        ? Colors.greenAccent.withValues(alpha: 0.08)
                        : Colors.transparent,
                    border: Border.all(
                      color: isActive
                          ? Colors.greenAccent.withValues(alpha: 0.6)
                          : Colors.transparent,
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: Colors.greenAccent.withValues(alpha: 0.25),
                              blurRadius: 14,
                              spreadRadius: 1,
                            )
                          ]
                        : [],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          size: isMobile ? 18 : 16,
                          color: isActive
                              ? Colors.greenAccent
                              : Colors.white70,
                        ),
                        if (!isMobile) const SizedBox(width: 8),
                        if (!isMobile)
                          Flexible(
                            child: GlitchText(
                              text: item.label,
                              textStyle: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: isActive
                                    ? Colors.greenAccent
                                    : Colors.white70,
                              ),
                              randomLetterSwitch: true,
                              glitchUpDown: true,
                              glitchChance: isActive ? 0.65 : 0.25,
                              glitchSpeed: Duration(
                                  milliseconds: isActive ? 250 : 400),
                              glitchIntensity: isActive ? 2 : 1,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
