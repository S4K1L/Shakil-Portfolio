import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Skill grid. Tiles are square, quiet by default, and lift with an accent
/// hairline on hover — the icon carries the colour, the chrome does not.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.skills});

  final List<Map<String, String>> skills;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = switch (width) {
      > Breaks.wide => 8,
      > 1000 => 6,
      > 600 => 5,
      _ => 4,
    };

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: skills.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: Space.sm + 2,
        mainAxisSpacing: Space.sm + 2,
        childAspectRatio: 1,
      ),
      itemBuilder: (_, i) => SkillTile(
        title: skills[i]['name']!,
        iconPath: skills[i]['icon']!,
      ),
    );
  }
}

class SkillTile extends StatefulWidget {
  const SkillTile({super.key, required this.title, required this.iconPath});

  final String title;
  final String iconPath;

  @override
  State<SkillTile> createState() => _SkillTileState();
}

class _SkillTileState extends State<SkillTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tiny = MediaQuery.sizeOf(context).width < 450;
    final decodeWidth =
        (72 * MediaQuery.devicePixelRatioOf(context)).round();

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: Motion.fast,
        curve: Motion.out,
        transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
        padding: EdgeInsets.all(tiny ? Space.sm : Space.md),
        decoration: BoxDecoration(
          color: _hover ? AppColors.raised : AppColors.card,
          borderRadius: Radii.panelAll,
          border: Border.all(
            color: _hover ? AppColors.lineAccent : AppColors.line,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: AnimatedOpacity(
                duration: Motion.fast,
                opacity: _hover ? 1 : 0.72,
                child: Image.asset(
                  widget.iconPath,
                  fit: BoxFit.contain,
                  cacheWidth: decodeWidth,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.extension_outlined,
                    color: AppColors.textLo,
                    size: 26,
                  ),
                ),
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppType.label(
                size: tiny ? 7.5 : 8.5,
                color: _hover ? AppColors.textHi : AppColors.textLo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
