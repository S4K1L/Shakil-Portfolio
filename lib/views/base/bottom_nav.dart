import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Primary navigation.
///
/// Indices are shown as mono `01…04` and the active item is marked by a
/// gradient underscore rather than a filled pill — the fill was the fourth
/// unrelated element on screen wearing the brand gradient.
class BottomNav extends StatelessWidget {
  const BottomNav({
    super.key,
    required this.activeIndex,
    required this.onItemTap,
  });

  final int activeIndex;
  final ValueChanged<int> onItemTap;

  static const _items = <(IconData, String)>[
    (Icons.terminal_rounded, 'Home'),
    (Icons.grid_view_rounded, 'Work'),
    (Icons.person_outline_rounded, 'About'),
    (Icons.mail_outline_rounded, 'Contact'),
  ];

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 560;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 620),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var i = 0; i < _items.length; i++)
            Expanded(
              child: _NavItem(
                index: i,
                icon: _items[i].$1,
                label: _items[i].$2,
                active: i == activeIndex,
                compact: compact,
                onTap: () => onItemTap(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.index,
    required this.icon,
    required this.label,
    required this.active,
    required this.compact,
    required this.onTap,
  });

  final int index;
  final IconData icon;
  final String label;
  final bool active;
  final bool compact;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.active || _hover;
    final color = widget.active
        ? AppColors.textHi
        : _hover
            ? AppColors.accentDim
            : AppColors.textLo;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, size: widget.compact ? 19 : 15, color: color),
                if (!widget.compact) ...[
                  const SizedBox(width: Space.sm),
                  Text(
                    '0${widget.index + 1}',
                    style: AppType.mono(
                      size: 9,
                      color: lit ? AppColors.signal : AppColors.textLo,
                      tracking: 0.5,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    widget.label.toUpperCase(),
                    style: AppType.label(size: 10, color: color),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 7),
            // Gradient underscore: the active marker.
            AnimatedContainer(
              duration: Motion.fast,
              curve: Motion.out,
              height: 2,
              width: widget.active ? (widget.compact ? 22 : 46) : 0,
              decoration: const BoxDecoration(
                gradient: Grads.brand,
                borderRadius: Radii.pillAll,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
