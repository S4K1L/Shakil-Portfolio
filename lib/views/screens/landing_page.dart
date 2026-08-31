import 'dart:ui' as ui;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import '../base/aurora_field.dart';
import '../base/bottom_nav.dart';
import '../base/floating_social_dock.dart';
import '../base/hero_portrait.dart';
import '../base/scroll_progress.dart';
import '../base/tech_marquee.dart';
import '../base/top_bar.dart';
import '../base/typewriter_text.dart';
import '../base/action_button.dart';
import '../base/stat_tile.dart';
import 'about_me_page.dart';
import 'hire_me_page.dart';
import 'projects_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final PageController _pageController = PageController();
  final FocusNode _focus = FocusNode();

  int _current = 0;
  static const int _pageCount = 4;

  static final PersonalData data = PersonalData.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) &&
        mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.raised,
          content: Text('Could not open $url', style: AppType.body(size: 13)),
        ),
      );
    }
  }

  void _goTo(int i) {
    if (i == _current) return;
    setState(() => _current = i);
    _pageController.animateToPage(i, duration: Motion.base, curve: Motion.inOut);
  }

  // Not const: LogicalKeyboardKey overrides `==`, which const maps disallow.
  static final _shortcuts = <LogicalKeyboardKey, int>{
    LogicalKeyboardKey.keyH: 0,
    LogicalKeyboardKey.digit1: 0,
    LogicalKeyboardKey.keyP: 1,
    LogicalKeyboardKey.digit2: 1,
    LogicalKeyboardKey.keyA: 2,
    LogicalKeyboardKey.digit3: 2,
    LogicalKeyboardKey.keyC: 3,
    LogicalKeyboardKey.digit4: 3,
  };

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    final key = event.logicalKey;

    final target = _shortcuts[key];
    if (target != null) {
      _goTo(target);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      if (_current < _pageCount - 1) _goTo(_current + 1);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      if (_current > 0) _goTo(_current - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);

    return Scaffold(
      body: KeyboardListener(
        focusNode: _focus,
        autofocus: true,
        onKeyEvent: _handleKey,
        child: Stack(
          children: [
            const Positioned.fill(child: AuroraField()),
            Positioned.fill(
              child: Column(
                children: [
                  ScrollProgressBar(
                    controller: _pageController,
                    pageCount: _pageCount,
                  ),
                  TopBar(availability: data.availability),
                  Expanded(
                    // `.builder` keeps off-screen pages out of the first
                    // frame; the previous `PageView(children: [...])` built
                    // all four screens — and every grid inside them — before
                    // anything was painted.
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: _pageCount,
                      onPageChanged: (i) => setState(() => _current = i),
                      itemBuilder: (_, i) => switch (i) {
                        0 => _HeroPage(onGoTo: _goTo, onLaunch: _launch),
                        1 => const ProjectsPage(),
                        2 => const AboutMePage(),
                        _ => const HireMePage(),
                      },
                    ),
                  ),
                  _NavBar(current: _current, onTap: _goTo),
                ],
              ),
            ),
            if (!compact)
              Positioned(
                left: Space.lg,
                top: 0,
                bottom: 0,
                child: Center(
                  child: FadeInLeft(
                    delay: const Duration(milliseconds: 700),
                    child: FloatingSocialDock(
                      onTap: _launch,
                      items: [
                        SocialItem(
                          icon: Icons.code_rounded,
                          label: 'GitHub',
                          url: data.github,
                        ),
                        SocialItem(
                          icon: Icons.work_outline_rounded,
                          label: 'LinkedIn',
                          url: data.linkedin,
                        ),
                        SocialItem(
                          icon: Icons.mail_outline_rounded,
                          label: 'Email',
                          url: data.mail,
                        ),
                        SocialItem(
                          icon: Icons.facebook_rounded,
                          label: 'Facebook',
                          url: data.facebook,
                        ),
                        SocialItem(
                          icon: Icons.call_outlined,
                          label: 'Call',
                          url: data.contact,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Frosted nav rail pinned to the bottom of the viewport.
class _NavBar extends StatelessWidget {
  const _NavBar({required this.current, required this.onTap});

  final int current;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 64,
          decoration: const BoxDecoration(
            color: Color(0xCC0A0C13),
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: Center(
            child: BottomNav(activeIndex: current, onItemTap: onTap),
          ),
        ),
      ),
    );
  }
}

// ─── Hero ─────────────────────────────────────────────────────────

class _HeroPage extends StatelessWidget {
  const _HeroPage({required this.onGoTo, required this.onLaunch});

  final ValueChanged<int> onGoTo;
  final Future<void> Function(String) onLaunch;

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final compact = Breaks.isCompact(context);
    final medium = Breaks.isMedium(context);

    final text = _HeroText(
      data: data,
      compact: compact,
      medium: medium,
      onGoTo: onGoTo,
      onLaunch: onLaunch,
    );

    final portrait = FadeIn(
      delay: const Duration(milliseconds: 200),
      child: HeroPortrait(size: compact ? 196 : (medium ? 280 : 340)),
    );

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: compact ? Space.gutterCompact : Space.gutter,
        vertical: compact ? Space.xl : Space.xxl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Space.maxContent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (compact)
                Column(children: [portrait, const SizedBox(height: Space.xl), text])
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: text),
                    SizedBox(width: medium ? Space.xxl : 56),
                    Expanded(flex: 4, child: portrait),
                  ],
                ),
              const SizedBox(height: Space.section - 24),
              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: _Readouts(stats: data.stats, compact: compact),
              ),
              const SizedBox(height: Space.xxl),
              FadeIn(
                delay: const Duration(milliseconds: 600),
                child: TechMarquee(items: data.techStack, speed: 18),
              ),
              if (!compact) ...[
                const SizedBox(height: Space.xl),
                FadeIn(
                  delay: const Duration(milliseconds: 700),
                  child: const _KeyHints(),
                ),
              ],
              const SizedBox(height: Space.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({
    required this.data,
    required this.compact,
    required this.medium,
    required this.onGoTo,
    required this.onLaunch,
  });

  final PersonalData data;
  final bool compact;
  final bool medium;
  final ValueChanged<int> onGoTo;
  final Future<void> Function(String) onLaunch;

  @override
  Widget build(BuildContext context) {
    final align =
        compact ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        FadeInDown(child: const _StatusLine()),
        const SizedBox(height: Space.xl),

        // The name is set solid, not gradient-filled. Weight and scale do the
        // work; the accent is spent on the one live element beside it.
        FadeInUp(
          delay: const Duration(milliseconds: 80),
          child: Text(
            'SHAKIL\nMAHMUD',
            textAlign: compact ? TextAlign.center : TextAlign.start,
            style: AppType.display(
              size: compact ? 44 : (medium ? 64 : 86),
              weight: FontWeight.w700,
              tracking: -3,
              height: 0.92,
            ),
          ),
        ),
        const SizedBox(height: Space.lg),

        FadeInUp(
          delay: const Duration(milliseconds: 160),
          child: TypewriterText(
            prefix: '~/ ',
            phrases: data.roles,
            textStyle: AppType.mono(
              size: compact ? 13 : (medium ? 15 : 17),
              color: AppColors.signal,
              weight: FontWeight.w500,
              tracking: 0.5,
            ),
          ),
        ),
        const SizedBox(height: Space.xl),

        FadeInUp(
          delay: const Duration(milliseconds: 240),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              data.tagline,
              textAlign: compact ? TextAlign.center : TextAlign.start,
              style: AppType.body(size: compact ? 14 : 15.5),
            ),
          ),
        ),
        const SizedBox(height: Space.xxl),

        FadeInUp(
          delay: const Duration(milliseconds: 320),
          child: Wrap(
            spacing: Space.md,
            runSpacing: Space.md,
            alignment: compact ? WrapAlignment.center : WrapAlignment.start,
            children: [
              ActionButton(
                label: 'View work',
                icon: Icons.grid_view_rounded,
                variant: ActionVariant.primary,
                onTap: () => onGoTo(1),
              ),
              ActionButton(
                label: 'Hire me',
                icon: Icons.north_east_rounded,
                onTap: () => onGoTo(3),
              ),
              ActionButton(
                label: 'Résumé',
                icon: Icons.description_outlined,
                onTap: () => onLaunch(data.cv),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// `● AVAILABLE — DHAKA, BD · UTC+6` — the one live element in the hero, and
/// the only thing carrying the signal colour.
class _StatusLine extends StatefulWidget {
  const _StatusLine();

  @override
  State<_StatusLine> createState() => _StatusLineState();
}

class _StatusLineState extends State<_StatusLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Wrap, not Row: at 375px the two segments plus the divider overflow by a
    // couple of pixels, and a Row has nowhere to put them.
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: Space.md,
      runSpacing: Space.sm,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _pulse,
            builder: (_, __) => Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.signal,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.signal.withValues(alpha: _pulse.value),
                    blurRadius: 10,
                    spreadRadius: 1.5,
                  ),
                ],
              ),
            ),
          ),
        ),
        Text(
          'AVAILABLE FOR WORK',
          style: AppType.label(size: 10, color: AppColors.signal),
        ),
        // The divider only reads as a separator when both segments share a
        // line; once it wraps it is just a mark dangling off the end.
        if (!Breaks.isCompact(context))
          const SizedBox(
            width: Lines.hair,
            height: 11,
            child: ColoredBox(color: AppColors.lineHi),
          ),
        Text(
          'DHAKA, BD · UTC+6',
          style: AppType.label(size: 10, color: AppColors.textLo),
        ),
      ],
    );
  }
}

/// Instrument-style readouts separated by hairlines rather than boxed cards.
class _Readouts extends StatelessWidget {
  const _Readouts({required this.stats, required this.compact});

  final List<Map<String, dynamic>> stats;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: compact ? Space.lg : Space.xxl,
      runSpacing: Space.xl,
      alignment: compact ? WrapAlignment.center : WrapAlignment.start,
      children: [
        for (final s in stats) StatTile(stat: s, compact: compact),
      ],
    );
  }
}

class _KeyHints extends StatelessWidget {
  const _KeyHints();

  static const _hints = [
    ('H', 'home'),
    ('P', 'projects'),
    ('A', 'about'),
    ('C', 'contact'),
    ('←→', 'move'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final (key, label) in _hints)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.sm,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: Radii.controlAll,
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Text(
                    key,
                    style: AppType.mono(
                      size: 10,
                      color: AppColors.textMid,
                      tracking: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: Space.sm),
                Text(
                  label,
                  style: AppType.mono(size: 10, color: AppColors.textLo),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
