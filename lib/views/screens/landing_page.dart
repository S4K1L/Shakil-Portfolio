// lib/views/screens/landing_page.dart
// World-class hero with: terminal boot, typewriter, glitch title, 3D-tilt
// profile, animated stats, tech marquee, magnetic CTAs — all wrapped in a
// neon cursor trail + Lottie robot that follows the mouse.

import 'dart:ui' as ui;
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:animated_background/animated_background.dart';
import 'package:s4k1l/data/personal_data.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:s4k1l/views/base/bug_flying_animation.dart';
import 'package:s4k1l/views/base/cursor_trail.dart';
import 'package:s4k1l/views/base/floating_social_dock.dart';
import 'package:s4k1l/views/base/magnetic_button.dart';
import 'package:s4k1l/views/base/matrix_rain.dart';
import 'package:s4k1l/views/base/scroll_progress.dart';
import 'package:s4k1l/views/base/stats_section.dart';
import 'package:s4k1l/views/base/tech_marquee.dart';
import 'package:s4k1l/views/base/terminal_window.dart';
import 'package:s4k1l/views/base/typewriter_text.dart';
import 'package:s4k1l/views/screens/about_me_page.dart';
import 'package:s4k1l/views/screens/projects_page.dart';
import 'hire_me_page.dart';
import '../base/glitch_image.dart';
import '../base/glitch_text.dart';
import '../base/top_bar.dart';
import '../base/bottom_nav.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  final FocusNode _focus = FocusNode();
  int currentIndex = 0;

  static const int _totalPages = 4; // home + projects + about + hire

  double mouseX = 0, mouseY = 0;

  bool get isMouseConnected =>
      RendererBinding.instance.mouseTracker.mouseIsConnected;

  PersonalData get data => PersonalData();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Could not open $url")),
      );
    }
  }

  void _goTo(int i) {
    setState(() => currentIndex = i);
    _pageController.animateToPage(
      i,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.keyH ||
        key == LogicalKeyboardKey.digit1) {
      _goTo(0);
    } else if (key == LogicalKeyboardKey.keyP ||
        key == LogicalKeyboardKey.digit2) {
      _goTo(1);
    } else if (key == LogicalKeyboardKey.keyA ||
        key == LogicalKeyboardKey.digit3) {
      _goTo(2);
    } else if (key == LogicalKeyboardKey.keyC ||
        key == LogicalKeyboardKey.digit4) {
      _goTo(3);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      if (currentIndex < _totalPages - 1) _goTo(currentIndex + 1);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      if (currentIndex > 0) _goTo(currentIndex - 1);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 760;
    final isTablet = size.width >= 760 && size.width < 1100;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: KeyboardListener(
        focusNode: _focus,
        autofocus: true,
        onKeyEvent: _handleKey,
        child: MouseRegion(
          onHover: (event) {
            setState(() {
              mouseX = event.position.dx;
              mouseY = event.position.dy;
            });
          },
          child: Stack(
            children: [
              // Layer 1: Animated particle background (existing)
              AnimatedBackground(
                behaviour: RandomParticleBehaviour(
                  options: const ParticleOptions(
                    baseColor: Color(0xFF00FF88),
                    spawnOpacity: 0.05,
                    opacityChangeRate: 0.05,
                    minOpacity: 0.01,
                    maxOpacity: 0.12,
                    spawnMinSpeed: 5.0,
                    spawnMaxSpeed: 20.0,
                    spawnMinRadius: 1.0,
                    spawnMaxRadius: 3.5,
                    particleCount: 60,
                  ),
                ),
                vsync: this,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(
                        (mouseX / size.width) * 2 - 1,
                        (mouseY / size.height) * 2 - 1,
                      ),
                      radius: 1.4,
                      colors: const [
                        Color(0xFF002820),
                        Color(0xFF010B13),
                        Colors.black,
                      ],
                    ),
                  ),
                ),
              ),

              // Layer 2: Matrix rain (very subtle)
              const Positioned.fill(
                child: MatrixRain(opacity: 0.06),
              ),

              // Layer 3: Grid overlay
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _GridPainter(),
                  ),
                ),
              ),

              // Layer 4: Cursor trail + page content
              Positioned.fill(
                child: CursorTrail(
                  child: Column(
                    children: [
                      ScrollProgressBar(
                        controller: _pageController,
                        pageCount: _totalPages,
                      ),
                      TopBar(onIconTap: () {}),
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          physics: const BouncingScrollPhysics(),
                          onPageChanged: (index) =>
                              setState(() => currentIndex = index),
                          children: [
                            _buildHeroSection(isMobile, isTablet, size),
                            const ProjectsPage(),
                            const AboutMePage(),
                            const HireMePage(),
                          ],
                        ),
                      ),
                      _buildBottomNav(),
                    ],
                  ),
                ),
              ),

              // Floating social dock (desktop only)
              if (!isMobile)
                Positioned(
                  left: 16,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: FadeInLeft(
                      delay: const Duration(milliseconds: 600),
                      child: FloatingSocialDock(
                        onTap: _launch,
                        items: [
                          SocialItem(
                            icon: Icons.code_rounded,
                            label: "GitHub",
                            url: data.github,
                          ),
                          SocialItem(
                            icon: Icons.work_outline,
                            label: "LinkedIn",
                            url: data.linkedin,
                          ),
                          SocialItem(
                            icon: Icons.email_outlined,
                            label: "Email",
                            url: data.mail,
                          ),
                          SocialItem(
                            icon: Icons.facebook,
                            label: "Facebook",
                            url: data.facebook,
                          ),
                          SocialItem(
                            icon: Icons.phone_rounded,
                            label: "Call",
                            url: data.contact,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // "Available" pill (top right)
              if (!isMobile)
                Positioned(
                  top: 70,
                  right: 24,
                  child: FadeInDown(
                    delay: const Duration(milliseconds: 500),
                    child: _AvailablePill(text: data.availability),
                  ),
                ),

              // Floating Lottie robot (kept as requested)
              BugFollowAnimation(
                size: size,
                mouseX: mouseX,
                mouseY: mouseY,
                isMouseConnected: isMouseConnected,
                lottieAsset: 'assets/images/robot.json',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────── HERO ───────────
  Widget _buildHeroSection(bool isMobile, bool isTablet, Size size) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 48,
        vertical: isMobile ? 28 : 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isMobile
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _heroContent(isMobile, isTablet),
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _heroContent(isMobile, isTablet),
                    ),
              const SizedBox(height: 40),

              // Stats row
              FadeInUp(
                delay: const Duration(milliseconds: 700),
                child: StatsSection(stats: data.stats),
              ),
              const SizedBox(height: 34),

              // Tech marquee
              FadeIn(
                delay: const Duration(milliseconds: 800),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: Colors.greenAccent.withValues(alpha: 0.25)),
                  ),
                  child: TechMarquee(items: data.techStack, speed: 18),
                ),
              ),
              const SizedBox(height: 24),
              FadeIn(
                delay: const Duration(milliseconds: 900),
                child: _HintRow(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _heroContent(bool isMobile, bool isTablet) {
    final leftContent = Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),

          // Eyebrow
          FadeInDown(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: isMobile
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                _BlinkDot(color: Colors.greenAccent),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    isMobile
                        ? "FLUTTER DEV · ${data.location.toUpperCase()}"
                        : "MID-LEVEL FLUTTER DEVELOPER · ${data.location.toUpperCase()}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.greenAccent,
                      fontSize: isMobile ? 10 : 11,
                      letterSpacing: isMobile ? 1.5 : 3,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Big title
          FadeInUp(
            delay: const Duration(milliseconds: 150),
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Colors.greenAccent, Colors.white, Colors.greenAccent],
              ).createShader(bounds),
              child: Text(
                "HI, I'M",
                style: TextStyle(
                  fontSize: isMobile
                      ? 20
                      : isTablet
                          ? 26
                          : 30,
                  letterSpacing: 4,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FadeInUp(
            delay: const Duration(milliseconds: 220),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: isMobile
                  ? Alignment.center
                  : Alignment.centerLeft,
              child: GlitchText(
                text: "SHAKIL MAHMUD",
                textStyle: TextStyle(
                  fontSize: isMobile
                      ? 34
                      : isTablet
                          ? 62
                          : 84,
                  fontWeight: FontWeight.w900,
                  letterSpacing: isMobile ? 1 : 2,
                  height: 1.0,
                ),
                glitchUpDown: true,
                randomLetterSwitch: true,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Typewriter
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: TypewriterText(
              prefix: "> ",
              phrases: data.roles,
              textStyle: TextStyle(
                fontSize: isMobile ? 16 : (isTablet ? 20 : 26),
                fontFamily: "monospace",
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Tagline
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 580),
              child: Text(
                data.tagline,
                textAlign:
                    isMobile ? TextAlign.center : TextAlign.start,
                style: TextStyle(
                  fontSize: isMobile ? 13 : 15,
                  height: 1.6,
                  color: Colors.white70,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // CTAs
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: Wrap(
              spacing: 14,
              runSpacing: 10,
              alignment: isMobile
                  ? WrapAlignment.center
                  : WrapAlignment.start,
              children: [
                MagneticButton(
                  label: "VIEW WORK",
                  icon: Icons.dashboard_customize_rounded,
                  primary: true,
                  onTap: () => _goTo(1),
                ),
                MagneticButton(
                  label: "ABOUT ME",
                  icon: Icons.person_outline_rounded,
                  onTap: () => _goTo(2),
                ),
                MagneticButton(
                  label: "HIRE ME",
                  icon: Icons.rocket_launch_rounded,
                  onTap: () => _goTo(3),
                ),
                MagneticButton(
                  label: "RESUME",
                  icon: Icons.download_rounded,
                  onTap: () => _launch(data.cv),
                ),
              ],
            ),
          ),
        ],
      );

    final rightContent = FadeInRight(
      delay: const Duration(milliseconds: 300),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _TiltedProfileImage(
            mouseX: mouseX,
            mouseY: mouseY,
            isMobile: isMobile,
            isTablet: isTablet,
          ),
          const SizedBox(height: 24),
          if (!isMobile)
            TerminalWindow(
              width: isTablet ? 360 : 440,
              title: "shakil@portfolio ~ \$ whoami",
              lines: const [
                TerminalLine(
                  prompt: "\$ ",
                  text: "cat about.txt",
                  color: Colors.white70,
                ),
                TerminalLine(
                  text: "Name  : Shakil Mahmud",
                  color: Colors.white,
                ),
                TerminalLine(
                  text: "Role  : Flutter Developer @ Join Venture AI",
                  color: Colors.white,
                ),
                TerminalLine(
                  text: "Stack : Flutter · Dart · Firebase · AI",
                  color: Colors.white,
                ),
                TerminalLine(
                  text: "Status: Available for new projects ✓",
                  color: Color(0xFF00FF88),
                  delayBeforeType: true,
                ),
                TerminalLine(
                  prompt: "\$ ",
                  text: "let's build something great.",
                  color: Colors.white70,
                  delayBeforeType: true,
                ),
              ],
            ),
        ],
      ),
    );

    if (isMobile) {
      return [rightContent, const SizedBox(height: 24), leftContent];
    }
    return [
      Flexible(flex: 6, child: leftContent),
      const SizedBox(width: 48),
      Flexible(flex: 5, child: rightContent),
    ];
  }

  Widget _buildBottomNav() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            border: Border(
              top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
            ),
          ),
          child: Center(
            child: BottomNav(
              activeIndex: currentIndex,
              onItemTap: (i) => _goTo(i),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────── Helper widgets ─────────

class _AvailablePill extends StatefulWidget {
  final String text;
  const _AvailablePill({required this.text});
  @override
  State<_AvailablePill> createState() => _AvailablePillState();
}

class _AvailablePillState extends State<_AvailablePill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final glow = 0.15 + _ctrl.value * 0.35;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.greenAccent.withValues(alpha: glow),
                blurRadius: 18,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _BlinkDot(color: Colors.greenAccent),
              const SizedBox(width: 8),
              Text(
                widget.text.toUpperCase(),
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BlinkDot extends StatefulWidget {
  final Color color;
  const _BlinkDot({required this.color});
  @override
  State<_BlinkDot> createState() => _BlinkDotState();
}

class _BlinkDotState extends State<_BlinkDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _ctrl,
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.8),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class _HintRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 760;
    if (isMobile) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _HintChip(k: "H", label: "Home"),
        _HintChip(k: "P", label: "Projects"),
        _HintChip(k: "A", label: "About"),
        _HintChip(k: "C", label: "Contact"),
        _HintChip(k: "→", label: "Next"),
      ],
    );
  }
}

class _HintChip extends StatelessWidget {
  final String k;
  final String label;
  const _HintChip({required this.k, required this.label});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.4)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              k,
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                fontFamily: "monospace",
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 11,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle grid overlay painted behind content.
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.greenAccent.withValues(alpha: 0.035)
      ..strokeWidth = 0.5;
    const step = 60.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) => false;
}

/// Profile image with 3D tilt on mouse move + orbiting neon ring.
class _TiltedProfileImage extends StatelessWidget {
  final double mouseX;
  final double mouseY;
  final bool isMobile;
  final bool isTablet;
  const _TiltedProfileImage({
    required this.mouseX,
    required this.mouseY,
    required this.isMobile,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenShort = size.shortestSide;
    final imgWidth = isMobile
        ? (screenShort * 0.62).clamp(180.0, 260.0)
        : isTablet
            ? 300.0
            : 380.0;

    final Widget img = SizedBox(
      width: imgWidth,
      height: imgWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00FF88).withValues(alpha: 0.35),
              blurRadius: 50,
              spreadRadius: 2,
            ),
            BoxShadow(
              color: const Color(0xFF00E5FF).withValues(alpha: 0.18),
              blurRadius: 80,
              spreadRadius: 4,
            ),
          ],
        ),
        child: ClipOval(
          child: GlitchImage(
            imageProvider: const AssetImage("assets/images/profile.png"),
            maxWidth: imgWidth,
            maxHeight: imgWidth,
          ),
        ),
      ),
    );

    if (isMobile) return img;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final dx = ((mouseX - centerX) / centerX).clamp(-1.0, 1.0);
    final dy = ((mouseY - centerY) / centerY).clamp(-1.0, 1.0);
    final tiltX = dy * 0.08;
    final tiltY = dx * -0.08;
    final scale = 1.02 + (dx.abs() + dy.abs()) * 0.015;

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.0008)
        ..rotateX(tiltX)
        ..rotateY(tiltY)
        ..scaleByDouble(scale, scale, scale, 1),
      child: img,
    );
  }
}
