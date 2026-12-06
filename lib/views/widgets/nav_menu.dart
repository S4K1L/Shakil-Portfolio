import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// Pill menu with a highlight that slides to whichever link is hovered.
class NavMenu extends StatefulWidget {
  const NavMenu({
    super.key,
    required this.labels,
    required this.onSelect,
    this.plain = false,
  });

  final List<String> labels;
  final ValueChanged<int> onSelect;

  /// Inside the floating pill nav: no own background, shadow or padding.
  final bool plain;

  @override
  State<NavMenu> createState() => _NavMenuState();
}

class _NavMenuState extends State<NavMenu> {
  static const _tones = [
    AppColors.c2,
    AppColors.c1,
    AppColors.c6,
    AppColors.c2,
    AppColors.c1,
  ];

  final _menuKey = GlobalKey();
  late final _keys = List.generate(widget.labels.length, (_) => GlobalKey());
  Rect? _rect;
  int _hot = 0;
  bool _on = false;

  void _enter(int i) {
    final m = _menuKey.currentContext?.findRenderObject() as RenderBox?;
    final b = _keys[i].currentContext?.findRenderObject() as RenderBox?;
    if (m == null || b == null) return;
    final o = b.localToGlobal(Offset.zero, ancestor: m);
    setState(() {
      _rect = o & b.size;
      _hot = i;
      _on = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pad = widget.plain ? 0.0 : 5.0;
    return MouseRegion(
      onExit: (_) => setState(() => _on = false),
      child: Container(
        key: _menuKey,
        padding: EdgeInsets.all(pad),
        decoration: widget.plain
            ? null
            : BoxDecoration(
                color: const Color(0xB3FFFFFF),
                borderRadius: BorderRadius.circular(999),
                boxShadow: const [
                  BoxShadow(color: AppColors.line, spreadRadius: 1),
                  BoxShadow(
                    color: Color(0x66141828),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                    spreadRadius: -16,
                  ),
                ],
              ),
        child: Stack(
          children: [
            if (_rect != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 450),
                curve: const Cubic(.2, .9, .2, 1),
                left: _rect!.left - pad,
                top: _rect!.top - pad,
                width: _rect!.width,
                height: _rect!.height,
                child: AnimatedScale(
                  scale: _on ? 1 : .9,
                  duration: const Duration(milliseconds: 300),
                  child: AnimatedOpacity(
                    opacity: _on ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        color: _tones[_hot % _tones.length],
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
              ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < widget.labels.length; i++)
                  Padding(
                    padding: EdgeInsets.only(left: i == 0 ? 0 : 2),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      onEnter: (_) => _enter(i),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => widget.onSelect(i),
                        child: Container(
                          key: _keys[i],
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 300),
                            style: AppType.sans(
                              15,
                              weight: FontWeight.w500,
                              color: _on && _hot == i
                                  ? Colors.white
                                  : AppColors.body,
                            ),
                            child: Text(widget.labels[i]),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
