import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/brand.dart';
import '../widgets/cursor_note.dart';
import '../widgets/display_lines.dart';
import '../widgets/intro.dart';
import '../widgets/nav_menu.dart';
import '../widgets/pill_button.dart';

/// Section anchors shared by the nav, the pill nav and the page.
const kNavLabels = ['Work', 'About', 'Experience', 'Services', 'Contact'];

/// Index of the Contact anchor in [kNavLabels].
const kContactIndex = 4;

class HeroSection extends StatefulWidget {
  const HeroSection({super.key, required this.onNav});

  /// Index into [kNavLabels], or -1 for the top of the page.
  final ValueChanged<int> onNav;

  static const _portraitRatio = 1040 / 1207;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  /// One-shot choreography for the whole hero (0→1).
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  /// Endless loop that drives the floating comments.
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  );

  final _pointer = ValueNotifier<Offset>(Offset.zero);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _intro.value = 1;
    } else {
      _intro.forward();
      _float.repeat();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    _float.dispose();
    _pointer.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent e, Size size) {
    _pointer.value = Offset(
      (e.localPosition.dx / size.width * 2 - 1).clamp(-1.0, 1.0),
      (e.localPosition.dy / size.height * 2 - 1).clamp(-1.0, 1.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final onNav = widget.onNav;
    final data = PersonalData.instance;
    final size = MediaQuery.sizeOf(context);
    final w = size.width;
    final mobile = Breaks.tablet(w) || w / size.height <= 4 / 5;
    final h = math.max(mobile ? 660.0 : 680.0, size.height);

    // ── bigname ──
    final bigSize =
        mobile ? math.min(w * .36, h * .26) : math.min(w * .40, h * .62);

    // ── portrait ──
    final ph = h * (mobile ? .70 : .86);
    final pw =
        math.min(ph * HeroSection._portraitRatio, w * (mobile ? 1.0 : .36));

    final lineSize =
        mobile ? math.min(w * .086, 40.0) : clampVw(w, 34, 3.4, 58);

    final intro = _intro;
    // Pointer parallax is a desktop-only nicety.
    Widget depth(double d, Widget child) => mobile
        ? child
        : Parallax(pointer: _pointer, depth: d, child: child);

    return MouseRegion(
      onHover: mobile ? null : (e) => _onHover(e, Size(w, h)),
      onExit: (_) => _pointer.value = Offset.zero,
      child: SizedBox(
        height: h,
        width: w,
        child: ClipRect(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Intro(
                  animation: intro,
                  begin: 0,
                  end: .45,
                  dy: 0,
                  curve: Curves.easeOut,
                  child: const _Glow(),
                ),
              ),

              // Huge name behind the portrait.
              Positioned(
                top: mobile ? 76 : h * .07,
                left: 0,
                right: 0,
                child: depth(
                  -14,
                  Intro(
                    animation: intro,
                    begin: .06,
                    end: .5,
                    dy: bigSize * .28,
                    scaleFrom: .94,
                    curve: Curves.easeOutQuart,
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: mobile ? 14 : 0),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          data.firstName,
                          maxLines: 1,
                          softWrap: false,
                          style: AppType.display(
                            bigSize,
                            color: AppColors.c1,
                            height: .8,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Cut-out portrait.
              Positioned(
                bottom: 0,
                left: mobile ? 0 : (w - pw) / 2,
                width: mobile ? w : pw,
                height: ph,
                child: depth(
                  9,
                  Intro(
                    animation: intro,
                    begin: .16,
                    end: .62,
                    dy: ph * .07,
                    scaleFrom: .97,
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.bottomCenter,
                    child: Image.asset(
                      'assets/images/portrait.png',
                      // On phones the photo fills the full box height (70% of
                      // the hero, like the reference) and trims a little off
                      // the sides instead of shrinking to fit the narrow width.
                      fit: mobile ? BoxFit.cover : BoxFit.contain,
                      alignment: Alignment.bottomCenter,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              ),

              // Floating comments.
              ..._notes(data, w, h, mobile, depth),

              // Nav.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Intro(
                  animation: intro,
                  begin: .04,
                  end: .36,
                  dy: -16,
                  child: _Nav(w: w, mobile: mobile, onNav: onNav),
                ),
              ),

              // Copy block.
              if (mobile)
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 24,
                  child: Intro(
                    animation: intro,
                    begin: .34,
                    end: .7,
                    dy: 36,
                    child: _Copy(
                      data: data,
                      lineSize: lineSize,
                      mobile: true,
                      w: w,
                      h: h,
                      onNav: onNav,
                    ),
                  ),
                )
              else
                Positioned(
                  left: w * .04,
                  bottom: h * .07,
                  width: math.min(w * .26, 420),
                  child: Intro(
                    animation: intro,
                    begin: .34,
                    end: .7,
                    dy: 36,
                    child: _Copy(
                      data: data,
                      lineSize: lineSize,
                      mobile: false,
                      w: w,
                      h: h,
                      onNav: onNav,
                    ),
                  ),
                ),

              if (!mobile)
                Positioned(
                  right: w * .04,
                  bottom: h * .07,
                  child: Intro(
                    animation: intro,
                    begin: .46,
                    end: .82,
                    dy: 30,
                    child: _Side(data: data, w: w, intro: intro),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _notes(PersonalData data, double w, double h, bool mobile,
      Widget Function(double, Widget) depth) {
    final n = data.heroNotes;
    final fs = mobile ? 12.5 : clampVw(w, 14, 1.1, 17);
    final pad = mobile
        ? const EdgeInsets.fromLTRB(10, 7, 12, 7)
        : const EdgeInsets.fromLTRB(12, 9, 16, 9);
    // Each comment pops in after the portrait lands, then bobs forever;
    // on desktop it also drifts further with the pointer than the portrait.
    Widget note(int i, Color c, double angle) {
      final start = .52 + i * .07;
      return depth(
        26,
        Intro(
          animation: _intro,
          begin: start,
          end: start + .2,
          dy: 14,
          scaleFrom: .4,
          curve: Curves.easeOutBack,
          alignment: Alignment.topLeft,
          child: Floaty(
            animation: _float,
            phase: i * .31,
            amplitude: mobile ? 3.5 : 5,
            child: CursorNote(
              color: c,
              text: n[i]['text']!,
              fontSize: fs,
              angle: angle,
              padding: pad,
              cursorSize: mobile ? 16 : 20,
              cursorOffset: mobile ? -12 : -16,
            ),
          ),
        ),
      );
    }

    if (mobile) {
      return [
        Positioned(
            top: h * .34, left: w * .05, child: note(0, AppColors.c2, -4)),
        Positioned(
            top: h * .30, right: w * .05, child: note(1, AppColors.c1, 3)),
        Positioned(
            top: h * .48, right: 4, child: note(2, AppColors.c6, -2)),
      ];
    }
    return [
      Positioned(top: h * .40, left: w * .18, child: note(0, AppColors.c2, -4)),
      Positioned(top: h * .26, right: w * .24, child: note(1, AppColors.c1, 3)),
      Positioned(
          top: h * .58, right: w * .22, child: note(2, AppColors.c6, -2)),
    ];
  }
}

// ─── Background glow ────────────────────────────────────────────────────────

class _Glow extends StatelessWidget {
  const _Glow();

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: const CustomPaint(painter: _GlowPainter()),
      ),
    );
  }
}

/// Three soft blobs, positioned as in `.hero:before` (box inset -10%).
class _GlowPainter extends CustomPainter {
  const _GlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // The pseudo-element is 120% of the hero and offset by -10%.
    final bw = size.width * 1.2, bh = size.height * 1.2;
    final ox = -size.width * .1, oy = -size.height * .1;

    void blob(double rx, double ry, double cx, double cy, Color c, double a) {
      final center = Offset(ox + bw * cx, oy + bh * cy);
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.scale(bw * rx, bh * ry);
      final shader = ui.Gradient.radial(
        Offset.zero,
        1,
        [c.withValues(alpha: a), c.withValues(alpha: 0)],
        [0, .7],
      );
      canvas.drawCircle(Offset.zero, 1, Paint()..shader = shader);
      canvas.restore();
    }

    blob(.26, .36, .50, .62, AppColors.c4, .30);
    blob(.22, .30, .36, .40, AppColors.c5, .34);
    blob(.24, .32, .66, .38, AppColors.c2, .22);
  }

  @override
  bool shouldRepaint(_GlowPainter old) => false;
}

// ─── Nav ────────────────────────────────────────────────────────────────────

class _Nav extends StatelessWidget {
  const _Nav({required this.w, required this.mobile, required this.onNav});

  final double w;
  final bool mobile;
  final ValueChanged<int> onNav;

  @override
  Widget build(BuildContext context) {
    final collapsed = Breaks.navCollapsed(w);
    final small = mobile;
    final brand = Brand(
      name: PersonalData.instance.brandName,
      onTap: () => onNav(-1),
      size: small ? 34 : 40,
      fontSize: small ? 15 : 22,
      gap: small ? 10 : 12,
    );
    final talk = PillButton(
      label: 'Say hello',
      trailing: '↗',
      gap: 8,
      height: small ? 40 : 46,
      hPad: small ? 16 : 20,
      fontSize: small ? 14 : 15,
      hoverColor: AppColors.c1,
      lift: false,
      onTap: () => onNav(kContactIndex),
    );

    return SizedBox(
      height: small ? 68 : 84,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: small ? 20 : w * .04),
        child: Row(
          children: collapsed
              ? [
                  // Brand takes whatever the button leaves, scaling down if needed.
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: brand,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  talk,
                ]
              : [
                  Expanded(
                      child: Align(
                          alignment: Alignment.centerLeft, child: brand)),
                  NavMenu(labels: kNavLabels, onSelect: onNav),
                  Expanded(
                      child: Align(
                          alignment: Alignment.centerRight, child: talk)),
                ],
        ),
      ),
    );
  }
}

// ─── Copy ───────────────────────────────────────────────────────────────────

class _Copy extends StatelessWidget {
  const _Copy({
    required this.data,
    required this.lineSize,
    required this.mobile,
    required this.w,
    required this.h,
    required this.onNav,
  });

  final PersonalData data;
  final double lineSize;
  final bool mobile;
  final double w, h;
  final ValueChanged<int> onNav;

  @override
  Widget build(BuildContext context) {
    final helloSize = mobile ? 15.0 : clampVw(w, 17, 1.4, 21);
    final introSize = clampVw(w, 15, 1.1, 17);
    final showIntro = !mobile && !(h <= 760);

    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              data.heroGreeting,
              style: AppType.sans(helloSize, weight: FontWeight.w600),
            ),
            const SizedBox(width: 8),
            Text('👋', style: TextStyle(fontSize: helloSize)),
          ],
        ),
        SizedBox(height: mobile ? 6 : 10),
        DisplayLines(
          size: lineSize,
          height: .98,
          lines: const [
            [Seg('I ship'), Seg('apps', hl: true)],
            [Seg('people'), Seg('love.', mark: true)],
          ],
        ),
        if (showIntro) ...[
          const SizedBox(height: 18),
          Text(
            data.heroIntro,
            style: AppType.sans(introSize, color: AppColors.body, height: 1.5),
          ),
        ],
        SizedBox(height: mobile ? 14 : 24),
        if (mobile)
          Row(
            children: [
              Expanded(
                flex: 6,
                child: PillButton(
                  label: 'See my work',
                  trailing: '→',
                  gap: 8,
                  height: 46,
                  hPad: 12,
                  fontSize: 14,
                  onTap: () => onNav(0),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: PillButton(
                  label: 'About me',
                  style: PillStyle.ghost,
                  height: 46,
                  hPad: 12,
                  fontSize: 14,
                  onTap: () => onNav(1),
                ),
              ),
            ],
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PillButton(
                label: 'See my work',
                trailing: '→',
                onTap: () => onNav(0),
              ),
              const SizedBox(width: 10),
              PillButton(
                label: 'About me',
                style: PillStyle.ghost,
                onTap: () => onNav(1),
              ),
            ],
          ),
      ],
    );

    if (!mobile) return column;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.all(18),
          color: const Color(0xD1FFFFFF),
          child: column,
        ),
      ),
    );
  }
}

// ─── Availability + counters ────────────────────────────────────────────────

class _Side extends StatelessWidget {
  const _Side({required this.data, required this.w, required this.intro});

  final PersonalData data;
  final double w;
  final Animation<double> intro;

  @override
  Widget build(BuildContext context) {
    final numSize = clampVw(w, 40, 3.6, 62);
    final labelSize = (w <= 1200) ? 12.0 : 14.0;
    final gap = (w <= 1200) ? 22.0 : 34.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const _Avail(),
        const SizedBox(height: 22),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < data.heroStats.length; i++) ...[
              if (i > 0) SizedBox(width: gap),
              _Stat(
                value: data.heroStats[i].$1,
                suffix: data.heroStats[i].$2,
                label: data.heroStats[i].$3,
                numSize: numSize,
                labelSize: labelSize,
                intro: intro,
                // Counters tick up one after another.
                begin: .55 + i * .08,
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _Avail extends StatefulWidget {
  const _Avail();

  @override
  State<_Avail> createState() => _AvailState();
}

class _AvailState extends State<_Avail> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeTransition(
          opacity: Tween(begin: 1.0, end: .35).animate(
            CurvedAnimation(parent: _c, curve: Curves.easeInOut),
          ),
          child: Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: AppColors.c6,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.c6.withValues(alpha: .22),
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 15),
        Text(
          PersonalData.instance.availabilityLine,
          style: AppType.sans(15, weight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.value,
    required this.suffix,
    required this.label,
    required this.numSize,
    required this.labelSize,
    required this.intro,
    required this.begin,
  });

  final int value;
  final String suffix;
  final String label;
  final double numSize;
  final double labelSize;
  final Animation<double> intro;
  final double begin;

  @override
  Widget build(BuildContext context) {
    final count = Interval(begin, 1, curve: Curves.easeOutCubic);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AnimatedBuilder(
          animation: intro,
          builder: (_, __) => Text(
            '${(value * count.transform(intro.value)).round()}$suffix',
            style: AppType.display(numSize, height: .9).copyWith(
              fontFeatures: const [ui.FontFeature.tabularFigures()],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: AppType.sans(labelSize,
              color: AppColors.dim, weight: FontWeight.w500),
        ),
      ],
    );
  }
}
