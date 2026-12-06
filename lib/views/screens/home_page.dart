import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../sections/about_section.dart';
import '../sections/clients_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/process_section.dart';
import '../sections/quotes_section.dart';
import '../sections/services_section.dart';
import '../sections/work_section.dart';
import '../widgets/brand.dart';
import '../widgets/nav_menu.dart';
import '../widgets/page_scope.dart';
import '../widgets/pill_button.dart';

/// The whole portfolio: one long scroll with anchor navigation.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();

  // work · about · experience · services · contact (matches kNavLabels)
  final _keys = List.generate(5, (_) => GlobalKey());
  bool _pill = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    final h = math.max(680.0, MediaQuery.sizeOf(context).height);
    final show = _scroll.hasClients && _scroll.offset > h * .7;
    if (show != _pill) setState(() => _pill = show);
  }

  void _goTo(int i) {
    if (i < 0) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOutCubic,
      );
      return;
    }
    final ctx = _keys[i].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: PageScope(
        controller: _scroll,
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scroll,
              child: Column(
                children: [
                  HeroSection(onNav: _goTo),
                  const ClientsSection(),
                  KeyedSubtree(key: _keys[0], child: const WorkSection()),
                  KeyedSubtree(key: _keys[1], child: const AboutSection()),
                  KeyedSubtree(key: _keys[2], child: const ExperienceSection()),
                  KeyedSubtree(key: _keys[3], child: const ServicesSection()),
                  const ProcessSection(),
                  const QuotesSection(),
                  KeyedSubtree(key: _keys[4], child: const ContactSection()),
                ],
              ),
            ),
            _PillNav(visible: _pill, onNav: _goTo),
            _ScrollProgress(controller: _scroll),
          ],
        ),
      ),
    );
  }
}

/// Hairline at the very top that fills as the page is read.
class _ScrollProgress extends StatelessWidget {
  const _ScrollProgress({required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 3,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            var p = 0.0;
            // The position has no extents until the first layout pass.
            if (controller.hasClients &&
                controller.position.hasContentDimensions) {
              final max = controller.position.maxScrollExtent;
              if (max > 0) p = (controller.offset / max).clamp(0.0, 1.0);
            }
            return Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: p,
                heightFactor: 1,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.c1, AppColors.c4, AppColors.c2],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Floating nav that drops in once the hero has scrolled away.
class _PillNav extends StatelessWidget {
  const _PillNav({required this.visible, required this.onNav});

  final bool visible;
  final ValueChanged<int> onNav;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);

    return Positioned(
      top: narrow ? 12 : 14,
      left: 0,
      right: 0,
      child: IgnorePointer(
        ignoring: !visible,
        child: Center(
          child: AnimatedSlide(
            offset: visible ? Offset.zero : const Offset(0, -1.4),
            duration: const Duration(milliseconds: 600),
            curve: kEaseOut,
            child: AnimatedOpacity(
              opacity: visible ? 1 : 0,
              duration: const Duration(milliseconds: 400),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
                    decoration: BoxDecoration(
                      color: const Color(0xCCFFFFFF),
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: const [
                        BoxShadow(color: AppColors.line, spreadRadius: 1),
                        BoxShadow(
                          color: Color(0x59141828),
                          blurRadius: 30,
                          offset: Offset(0, 12),
                          spreadRadius: -14,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Brand(
                          name: PersonalData.instance.brandName,
                          size: 34,
                          fontSize: 19,
                          gap: 12,
                          showName: !narrow,
                          onTap: () => onNav(-1),
                        ),
                        if (!narrow) ...[
                          const SizedBox(width: 14),
                          NavMenu(
                            labels: kNavLabels,
                            onSelect: onNav,
                            plain: true,
                          ),
                        ],
                        const SizedBox(width: 14),
                        PillButton(
                          label: 'Say hello ↗',
                          height: 40,
                          hPad: 18,
                          fontSize: 14,
                          hoverColor: AppColors.c1,
                          lift: false,
                          onTap: () => onNav(kContactIndex),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
