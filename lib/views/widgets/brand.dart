import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import 'hover.dart';

/// Round avatar + name, the reference's `.brand`.
class Brand extends StatelessWidget {
  const Brand({
    super.key,
    required this.name,
    required this.onTap,
    this.size = 40,
    this.fontSize = 24,
    this.gap = 12,
    this.showName = true,
  });

  final String name;
  final VoidCallback onTap;
  final double size;
  final double fontSize;
  final double gap;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Hover(
      onTap: onTap,
      builder: (_, __) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.c5,
              boxShadow: [BoxShadow(color: Colors.white, spreadRadius: 2)],
            ),
            child: Image.asset(
              'assets/images/portrait.png',
              fit: BoxFit.cover,
              alignment: const Alignment(0, -.62),
              filterQuality: FilterQuality.medium,
            ),
          ),
          if (showName) ...[
            SizedBox(width: gap),
            Text(
              name,
              style: AppType.display(fontSize, tracking: -.01),
            ),
          ],
        ],
      ),
    );
  }
}
