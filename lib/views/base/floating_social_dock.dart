import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';

class SocialItem {
  const SocialItem({
    required this.icon,
    required this.label,
    required this.url,
  });

  final IconData icon;
  final String label;
  final String url;
}

/// Vertical dock rail, desktop only. The connecting spine is a single
/// hairline so the icons read as stops on a track rather than loose buttons.
class FloatingSocialDock extends StatelessWidget {
  const FloatingSocialDock({
    super.key,
    required this.items,
    required this.onTap,
  });

  final List<SocialItem> items;
  final void Function(String url) onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _Spine(),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: _DockIcon(item: item, onTap: () => onTap(item.url)),
          ),
        const _Spine(),
      ],
    );
  }
}

class _Spine extends StatelessWidget {
  const _Spine();

  @override
  Widget build(BuildContext context) => Container(
        width: Lines.hair,
        height: 36,
        margin: const EdgeInsets.symmetric(vertical: Space.sm),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x00FFFFFF), AppColors.lineHi],
          ),
        ),
      );
}

class _DockIcon extends StatefulWidget {
  const _DockIcon({required this.item, required this.onTap});

  final SocialItem item;
  final VoidCallback onTap;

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
            duration: Motion.fast,
            curve: Motion.out,
            transform: Matrix4.translationValues(_hover ? 5 : 0, 0, 0),
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: _hover ? AppColors.raised : Colors.transparent,
              borderRadius: Radii.controlAll,
              border: Border.all(
                color: _hover ? AppColors.lineAccent : Colors.transparent,
              ),
            ),
            child: Icon(
              widget.item.icon,
              size: 17,
              color: _hover ? AppColors.accentDim : AppColors.textLo,
            ),
          ),
        ),
      ),
    );
  }
}
