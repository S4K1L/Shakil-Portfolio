import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import '../base/education_widgets.dart';
import '../base/experience_section.dart';
import '../base/hud_panel.dart';
import '../base/section_header.dart';
import '../base/skill_widgets.dart';
import '../base/stat_tile.dart';
import '../base/tech_marquee.dart';

class AboutMePage extends StatelessWidget {
  const AboutMePage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final compact = Breaks.isCompact(context);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        left: compact ? Space.gutterCompact : Space.gutter,
        right: compact ? Space.gutterCompact : Space.gutter,
        top: Space.xxl,
        bottom: Space.section,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Space.maxContent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(child: _Bio(data: data, compact: compact)),
              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 1,
                  eyebrow: 'what i do',
                  title: 'Services I',
                  highlight: 'offer.',
                  subtitle:
                      'End-to-end mobile products — from the first Figma frame '
                      'to the store release.',
                ),
              ),
              const SizedBox(height: Space.xl),
              _ServicesGrid(services: data.services),
              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 2,
                  eyebrow: 'how i work',
                  title: 'The',
                  highlight: 'process.',
                  accent: AppColors.signal,
                  subtitle:
                      'A predictable workflow, so you always know what happens '
                      'next and when.',
                ),
              ),
              const SizedBox(height: Space.xl),
              _ProcessRail(steps: data.process, compact: compact),
              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 3,
                  eyebrow: 'stack',
                  title: 'Skills and',
                  highlight: 'tools.',
                  subtitle:
                      'What I reach for daily, and the fundamentals I trust '
                      'under pressure.',
                ),
              ),
              const SizedBox(height: Space.xl),
              SkillsSection(skills: data.skills),
              const SizedBox(height: Space.xl),
              TechMarquee(items: data.techStack, reverse: true, speed: 13),
              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 4,
                  eyebrow: 'career',
                  title: 'Where I have',
                  highlight: 'worked.',
                  accent: AppColors.signal,
                ),
              ),
              const SizedBox(height: Space.xl),
              WorkExperienceSection(workExperience: data.workExperience),
              const SizedBox(height: Space.section - Space.xl),

              FadeInUp(
                child: const SectionHeader(
                  index: 5,
                  eyebrow: 'degree',
                  title: 'Education.',
                ),
              ),
              const SizedBox(height: Space.xl),
              EducationSection(education: data.education),
              const SizedBox(height: Space.section - Space.xl),

              FadeInUp(
                child: const SectionHeader(
                  index: 6,
                  eyebrow: 'wins',
                  title: 'Competitions and',
                  highlight: 'awards.',
                  accent: AppColors.gold,
                ),
              ),
              const SizedBox(height: Space.xl),
              _Awards(awards: data.achievements),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Bio ──────────────────────────────────────────────────────────

class _Bio extends StatelessWidget {
  const _Bio({required this.data, required this.compact});

  final PersonalData data;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final prose = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 20, height: Lines.hair,
                color: AppColors.signal),
            const SizedBox(width: Space.sm),
            Text(
              'WHO I AM',
              style: AppType.label(size: 9.5, color: AppColors.signal),
            ),
          ],
        ),
        const SizedBox(height: Space.lg),
        Text(data.intro, style: AppType.body(size: 15, height: 1.8)),
      ],
    );

    final readouts = Wrap(
      spacing: Space.xl,
      runSpacing: Space.lg,
      children: [for (final s in data.stats) StatTile(stat: s, compact: true)],
    );

    return HudPanel(
      padding: const EdgeInsets.all(Space.xxl - 4),
      bracketLength: 18,
      child: compact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                prose,
                const SizedBox(height: Space.xxl),
                readouts,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 3, child: prose),
                const SizedBox(width: 44),
                Expanded(flex: 2, child: readouts),
              ],
            ),
    );
  }
}

// ─── Services ─────────────────────────────────────────────────────

class _ServicesGrid extends StatelessWidget {
  const _ServicesGrid({required this.services});

  final List<Map<String, dynamic>> services;

  static const _icons = <String, IconData>{
    'phone_android': Icons.phone_iphone_rounded,
    'api': Icons.hub_outlined,
    'smart_toy': Icons.auto_awesome_outlined,
    'architecture': Icons.account_tree_outlined,
    'palette': Icons.gesture_rounded,
    'rocket_launch': Icons.rocket_launch_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width > Breaks.medium ? 3 : (width > 700 ? 2 : 1);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: Space.lg,
        mainAxisSpacing: Space.lg,
        mainAxisExtent: 232,
      ),
      itemBuilder: (_, i) {
        final s = services[i];
        return FadeInUp(
          delay: Motion.stagger(i),
          child: HudPanel(
            interactive: true,
            lift: 4,
            padding: const EdgeInsets.all(Space.xl - 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _icons[s['icon']] ?? Icons.code_rounded,
                      size: 20,
                      color: AppColors.accentDim,
                    ),
                    const Spacer(),
                    Text(
                      '0${i + 1}',
                      style: AppType.mono(size: 10, color: AppColors.textLo),
                    ),
                  ],
                ),
                const SizedBox(height: Space.lg),
                Text(
                  s['title'] as String,
                  style: AppType.display(
                    size: 16,
                    weight: FontWeight.w600,
                    tracking: -0.2,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: Space.sm),
                Expanded(
                  child: Text(
                    s['desc'] as String,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppType.body(size: 12.5, height: 1.6),
                  ),
                ),
                Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.xs,
                  children: [
                    for (final h
                        in List<String>.from(s['highlights'] ?? const []))
                      Text(
                        h.toUpperCase(),
                        style: AppType.label(size: 8, color: AppColors.textLo),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Process ──────────────────────────────────────────────────────

/// The four steps laid out on a single horizontal rule, with each step's
/// marker sitting on the line — a track rather than four disconnected cards.
class _ProcessRail extends StatelessWidget {
  const _ProcessRail({required this.steps, required this.compact});

  final List<Map<String, String>> steps;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (!compact)
          Padding(
            padding: const EdgeInsets.only(bottom: Space.lg),
            child: Row(
              children: [
                for (var i = 0; i < steps.length; i++)
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == 0
                                ? AppColors.signal
                                : AppColors.background,
                            border: Border.all(
                              color: AppColors.signal.withValues(
                                alpha: 1 - i * 0.2,
                              ),
                              width: 1.4,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: Lines.hair,
                            color: i == steps.length - 1
                                ? Colors.transparent
                                : AppColors.line,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        if (compact)
          Column(
            children: [
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.md),
                  child: _ProcessStep(step: steps[i]),
                ),
            ],
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < steps.length; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: i < steps.length - 1 ? Space.xl : 0,
                    ),
                    child: FadeInUp(
                      delay: Motion.stagger(i, step: 70),
                      child: _ProcessStep(step: steps[i]),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

class _ProcessStep extends StatelessWidget {
  const _ProcessStep({required this.step});

  final Map<String, String> step;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step['step']!,
          style: AppType.mono(
            size: 11,
            color: AppColors.signal,
            weight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: Space.sm),
        Text(
          step['title']!,
          style: AppType.display(size: 18, weight: FontWeight.w600,
              tracking: -0.3),
        ),
        const SizedBox(height: Space.sm),
        Text(step['desc']!, style: AppType.body(size: 12.5, height: 1.65)),
      ],
    );
  }
}

// ─── Awards ───────────────────────────────────────────────────────

class _Awards extends StatelessWidget {
  const _Awards({required this.awards});

  final List<String> awards;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < awards.length; i++)
          FadeInUp(
            delay: Motion.stagger(i, step: 40),
            child: _AwardRow(text: awards[i], index: i),
          ),
      ],
    );
  }
}

/// Awards render as ledger rows, not tiles — six equal cards was six boxes
/// competing with the six service cards directly above them.
class _AwardRow extends StatefulWidget {
  const _AwardRow({required this.text, required this.index});

  final String text;
  final int index;

  @override
  State<_AwardRow> createState() => _AwardRowState();
}

class _AwardRowState extends State<_AwardRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    // Entries are "Event - Venue - Placement"; the last segment is the result.
    final parts = widget.text.split(' - ');
    final result = parts.length > 1 ? parts.removeLast() : '';
    final title = parts.join(' · ');
    final isWin = result.toLowerCase().contains('champion');

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: Motion.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.lg,
        ),
        decoration: BoxDecoration(
          color: _hover ? AppColors.card : Colors.transparent,
          border: const Border(bottom: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            Text(
              (widget.index + 1).toString().padLeft(2, '0'),
              style: AppType.mono(size: 10, color: AppColors.textLo),
            ),
            const SizedBox(width: Space.lg),
            Icon(
              isWin ? Icons.emoji_events_rounded : Icons.military_tech_outlined,
              size: 16,
              color: isWin ? AppColors.gold : AppColors.textLo,
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(
                title,
                style: AppType.body(
                  size: 13.5,
                  color: _hover ? AppColors.textHi : AppColors.textMid,
                  height: 1.4,
                ),
              ),
            ),
            if (result.isNotEmpty) ...[
              const SizedBox(width: Space.md),
              Text(
                result.toUpperCase(),
                style: AppType.label(
                  size: 9,
                  color: isWin ? AppColors.gold : AppColors.textLo,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
