import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import '../base/action_button.dart';
import '../base/hud_panel.dart';
import '../base/project_card.dart';
import '../base/repo_grid.dart';
import '../base/section_header.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  final data = PersonalData.instance;
  String _category = 'All';
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;

    // Warm only the featured shots, and at the size the cards paint them.
    // The previous version precached all eight full-resolution PNGs — about
    // 2.7 MB of source decoded to far more in the raster cache — in a single
    // post-frame callback.
    final width = (420 * MediaQuery.devicePixelRatioOf(context)).round();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (final p in data.projects.where((p) => p['featured'] == true)) {
        precacheImage(
          ResizeImage(
            AssetImage(p['image'] as String),
            width: width,
            policy: ResizeImagePolicy.fit,
          ),
          context,
        );
      }
    });
  }

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  List<Map<String, dynamic>> get _filtered => _category == 'All'
      ? data.projects
      : data.projects.where((p) => p['category'] == _category).toList();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < Breaks.compact;
    final columns = width > Breaks.wide ? 3 : (width > 920 ? 2 : 1);
    final visible = _filtered;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: compact ? Space.gutterCompact : Space.gutter,
        vertical: Space.xxl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Space.maxContent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(
                child: const SectionHeader(
                  index: 1,
                  eyebrow: 'selected work',
                  title: 'Things I have',
                  highlight: 'shipped.',
                  subtitle:
                      'Apps I architected, built and released — across social, '
                      'AI, commerce, wellness and mobility.',
                ),
              ),
              const SizedBox(height: Space.xl),

              FadeInUp(
                delay: const Duration(milliseconds: 80),
                child: _Filters(
                  categories: data.categories,
                  active: _category,
                  onSelect: (c) => setState(() => _category = c),
                ),
              ),
              const SizedBox(height: Space.xl),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: visible.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: Space.lg,
                  mainAxisSpacing: Space.lg,
                  mainAxisExtent: 428,
                ),
                itemBuilder: (_, i) {
                  final p = visible[i];
                  return FadeInUp(
                    delay: Motion.stagger(i),
                    child: ProjectCard(
                      project: p,
                      onOpenRepo: () => _launch(p['github'] as String),
                      onOpenStore: p['store'] != null
                          ? () => _launch(p['store'] as String)
                          : null,
                      onPreview: () => _openDetail(p),
                    ),
                  );
                },
              ),

              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 2,
                  eyebrow: 'open source',
                  title: 'Selected',
                  highlight: 'repositories.',
                  accent: AppColors.signal,
                  subtitle:
                      'A cross-section of the public work — production apps, '
                      'tooling, and the Arduino builds. Any card opens GitHub.',
                ),
              ),
              const SizedBox(height: Space.xl),
              FadeInUp(
                delay: const Duration(milliseconds: 80),
                child: RepoGrid(
                  repos: data.githubRepos,
                  totalCount: PersonalData.totalPublicRepos,
                  buildUrl: data.repoUrl,
                  profileUrl: '${data.github}?tab=repositories',
                ),
              ),

              const SizedBox(height: Space.section),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(Map<String, dynamic> project) {
    showDialog<void>(
      context: context,
      barrierColor: const Color(0xE006070C),
      builder: (_) => _DetailDialog(project: project, onLaunch: _launch),
    );
  }
}

// ─── Category filter ──────────────────────────────────────────────

class _Filters extends StatelessWidget {
  const _Filters({
    required this.categories,
    required this.active,
    required this.onSelect,
  });

  final List<String> categories;
  final String active;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: Space.sm,
      runSpacing: Space.sm,
      children: [
        for (final c in categories)
          _FilterChip(
            label: c,
            active: c == active,
            onTap: () => onSelect(c),
          ),
      ],
    );
  }
}

class _FilterChip extends StatefulWidget {
  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.active || _hover;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md + 2,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: widget.active ? AppColors.accentWash : Colors.transparent,
            borderRadius: Radii.controlAll,
            border: Border.all(
              color: widget.active
                  ? AppColors.lineAccent
                  : lit
                      ? AppColors.lineHi
                      : AppColors.line,
            ),
          ),
          child: Text(
            widget.label.toUpperCase(),
            style: AppType.label(
              size: 9.5,
              color: widget.active
                  ? AppColors.accentDim
                  : lit
                      ? AppColors.textMid
                      : AppColors.textLo,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Detail dialog ────────────────────────────────────────────────

class _DetailDialog extends StatelessWidget {
  const _DetailDialog({required this.project, required this.onLaunch});

  final Map<String, dynamic> project;
  final Future<void> Function(String) onLaunch;

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);
    final tech = List<String>.from(project['tech'] ?? const []);
    final features = List<String>.from(project['features'] ?? const []);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: compact ? Space.lg : 40,
        vertical: compact ? Space.xl : 40,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: HudPanel(
          fill: AppColors.surface,
          padding: EdgeInsets.zero,
          clip: true,
          bracketLength: 20,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 7,
                      child: Image.asset(
                        project['image'] as String,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.surface.withValues(alpha: 0.96),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: Space.md,
                      right: Space.md,
                      child: _CloseButton(
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(Space.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Expanded(
                            child: Text(
                              project['name'] as String,
                              style: AppType.display(size: compact ? 24 : 30),
                            ),
                          ),
                          Text(
                            (project['category'] as String).toUpperCase(),
                            style: AppType.label(
                              size: 9.5,
                              color: AppColors.signal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Space.md),
                      Text(
                        project['desc'] as String,
                        style: AppType.body(size: 14.5),
                      ),
                      if (tech.isNotEmpty) ...[
                        const SizedBox(height: Space.xl),
                        _Caption(text: 'Stack', color: AppColors.accent),
                        const SizedBox(height: Space.md),
                        Wrap(
                          spacing: Space.sm,
                          runSpacing: Space.sm,
                          children: [
                            for (final t in tech)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Space.md - 2,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.accentWash,
                                  borderRadius: Radii.controlAll,
                                  border:
                                      Border.all(color: AppColors.lineAccent),
                                ),
                                child: Text(
                                  t,
                                  style: AppType.mono(
                                    size: 10,
                                    color: AppColors.accentDim,
                                    tracking: 0.4,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                      if (features.isNotEmpty) ...[
                        const SizedBox(height: Space.xl),
                        _Caption(text: 'Key features',
                            color: AppColors.signal),
                        const SizedBox(height: Space.md),
                        for (final f in features)
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: Space.sm + 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Container(
                                    width: 5,
                                    height: 5,
                                    color: AppColors.signal,
                                  ),
                                ),
                                const SizedBox(width: Space.md),
                                Expanded(
                                  child: Text(
                                    f,
                                    style: AppType.body(size: 13.5,
                                        height: 1.55),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                      const SizedBox(height: Space.xl),
                      Wrap(
                        spacing: Space.md,
                        runSpacing: Space.md,
                        children: [
                          if (project['store'] != null)
                            ActionButton(
                              label: 'Open in store',
                              icon: Icons.storefront_outlined,
                              variant: ActionVariant.primary,
                              onTap: () =>
                                  onLaunch(project['store'] as String),
                            ),
                          if (project['github'] != null)
                            ActionButton(
                              label: 'View source',
                              icon: Icons.code_rounded,
                              onTap: () =>
                                  onLaunch(project['github'] as String),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Container(width: 14, height: Lines.hair, color: color),
          const SizedBox(width: Space.sm),
          Text(text.toUpperCase(), style: AppType.label(size: 9, color: color)),
        ],
      );
}

class _CloseButton extends StatefulWidget {
  const _CloseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_CloseButton> createState() => _CloseButtonState();
}

class _CloseButtonState extends State<_CloseButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: _hover ? AppColors.raised : AppColors.surface,
            borderRadius: Radii.controlAll,
            border: Border.all(
              color: _hover ? AppColors.lineHi : AppColors.line,
            ),
          ),
          child: Icon(
            Icons.close_rounded,
            size: 15,
            color: _hover ? AppColors.textHi : AppColors.textMid,
          ),
        ),
      ),
    );
  }
}
