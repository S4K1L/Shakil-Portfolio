// lib/views/base/floating_social_dock.dart
// A floating vertical social dock with magnetic hover and tooltip.

import 'package:flutter/material.dart';

class SocialItem {
  final IconData icon;
  final String label;
  final String url;
  final Color color;
  const SocialItem({
    required this.icon,
    required this.label,
    required this.url,
    this.color = const Color(0xFF00FF88),
  });
}

class FloatingSocialDock extends StatelessWidget {
  final List<SocialItem> items;
  final void Function(String url) onTap;

  const FloatingSocialDock({
    super.key,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 2,
          height: 40,
          color: Colors.white.withValues(alpha: 0.2),
        ),
        const SizedBox(height: 8),
        for (final it in items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: _DockIcon(item: it, onTap: () => onTap(it.url)),
          ),
        const SizedBox(height: 8),
        Container(
          width: 2,
          height: 40,
          color: Colors.white.withValues(alpha: 0.2),
        ),
      ],
    );
  }
}

class _DockIcon extends StatefulWidget {
  final SocialItem item;
  final VoidCallback onTap;
  const _DockIcon({required this.item, required this.onTap});

  @override
  State<_DockIcon> createState() => _DockIconState();
}

class _DockIconState extends State<_DockIcon> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Tooltip(
          message: widget.item.label,
          preferBelow: false,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            transform: Matrix4.identity()
              ..translateByDouble(_hover ? -6.0 : 0.0, 0.0, 0, 1),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: widget.item.color
                    .withValues(alpha: _hover ? 0.95 : 0.35),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.item.color
                      .withValues(alpha: _hover ? 0.5 : 0.12),
                  blurRadius: _hover ? 18 : 8,
                ),
              ],
            ),
            child: Icon(
              widget.item.icon,
              color: _hover ? widget.item.color : Colors.white70,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}
