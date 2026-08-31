import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import 'hud_panel.dart';

/// A project tile: screenshot, meta line, description, stack, actions.
///
/// The whole card opens the detail dialog; the two action buttons are
/// separate hit targets that bypass it.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onOpenRepo,
    required this.onPreview,
    this.onOpenStore,
  });

  final Map<String, dynamic> project;
  final VoidCallback onOpenRepo;
  final VoidCallback onPreview;
  final VoidCallback? onOpenStore;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final tech = List<String>.from(p['tech'] ?? const []);
    final featured = p['featured'] == true;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: HudPanel(
        onTap: widget.onPreview,
        accent: featured ? AppColors.signal : AppColors.accent,
        padding: EdgeInsets.zero,
        clip: true,
        lift: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Shot(
              path: p['image'] as String,
              category: (p['category'] ?? '') as String,
              featured: featured,
              zoomed: _hover,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Expanded(
                          child: Text(
                            p['name'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppType.display(
                              size: 19,
                              weight: FontWeight.w700,
                              tracking: -0.4,
                              height: 1.2,
                            ),
                          ),
                        ),
                        Text(
                          (p['date'] ?? '') as String,
                          style: AppType.mono(size: 9.5),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.sm),
                    Text(
                      p['desc'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppType.body(size: 13, height: 1.55),
                    ),
                    const SizedBox(height: Space.md),
                    Wrap(
                      spacing: Space.sm - 2,
                      runSpacing: Space.xs + 2,
                      children: [
                        for (final t in tech.take(4)) _StackChip(label: t),
                      ],
                    ),
                    const Spacer(),
                    const Divider(
                      color: AppColors.line,
                      height: Space.xl,
                      thickness: Lines.hair,
                    ),
                    Row(
                      children: [
                        _MiniAction(
                          icon: Icons.code_rounded,
                          label: 'Code',
                          onTap: widget.onOpenRepo,
                        ),
                        if (widget.onOpenStore != null) ...[
                          const SizedBox(width: Space.lg),
                          _MiniAction(
                            icon: Icons.storefront_outlined,
                            label: 'Store',
                            onTap: widget.onOpenStore!,
                          ),
                        ],
                        const Spacer(),
                        AnimatedSlide(
                          duration: Motion.fast,
                          offset: Offset(_hover ? 0.14 : 0, 0),
                          child: Row(
                            children: [
                              Text(
                                'DETAILS',
                                style: AppType.label(
                                  size: 9.5,
                                  color: AppColors.accentDim,
                                ),
                              ),
                              const SizedBox(width: Space.xs + 1),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 13,
                                color: AppColors.accentDim,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Shot extends StatelessWidget {
  const _Shot({
    required this.path,
    required this.category,
    required this.featured,
    required this.zoomed,
  });

  final String path;
  final String category;
  final bool featured;
  final bool zoomed;

  @override
  Widget build(BuildContext context) {
    // Cards are ~400px wide at most; decoding the full-resolution PNG wastes
    // several megabytes of raster cache per project.
    final decodeWidth =
        (420 * MediaQuery.devicePixelRatioOf(context)).round();

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedScale(
            duration: Motion.base,
            curve: Motion.out,
            scale: zoomed ? 1.04 : 1,
            child: Image.asset(
              path,
              fit: BoxFit.cover,
              cacheWidth: decodeWidth,
              filterQuality: FilterQuality.medium,
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x2206070C), Color(0xF20F121B)],
                stops: [0.35, 1.0],
              ),
            ),
          ),
          Positioned(
            top: Space.md,
            left: Space.md,
            right: Space.md,
            child: Row(
              children: [
                if (featured)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Space.sm,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.signalWash,
                      borderRadius: Radii.controlAll,
                      border: Border.all(color: AppColors.lineSignal),
                    ),
                    child: Text(
                      'FEATURED',
                      style: AppType.label(size: 8.5, color: AppColors.signal),
                    ),
                  ),
                const Spacer(),
                Text(
                  category.toUpperCase(),
                  style: AppType.label(size: 8.5, color: AppColors.textMid),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StackChip extends StatelessWidget {
  const _StackChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.line),
          borderRadius: Radii.controlAll,
        ),
        child: Text(
          label,
          style: AppType.mono(size: 9, color: AppColors.textMid, tracking: 0.4),
        ),
      );
}

class _MiniAction extends StatefulWidget {
  const _MiniAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  State<_MiniAction> createState() => _MiniActionState();
}

class _MiniActionState extends State<_MiniAction> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final color = _hover ? AppColors.signal : AppColors.textLo;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              widget.label.toUpperCase(),
              style: AppType.label(size: 9, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
