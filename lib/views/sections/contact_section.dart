import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/personal_data.dart';
import '../../utils/launch.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/hover.dart';
import '../widgets/pill_button.dart';
import '../widgets/reveal.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  final data = PersonalData.instance;
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);
  late Timer _tick;
  late String _time = _now();
  bool _copied = false;

  String _now() {
    final t = DateTime.now().toUtc().add(Duration(hours: data.utcOffsetHours));
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}';
  }

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 20), (_) {
      final n = _now();
      if (n != _time && mounted) setState(() => _time = n);
    });
  }

  @override
  void dispose() {
    _tick.cancel();
    _blink.dispose();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: data.email));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final pad = clampVw(w, 28, 5, 80);
    final big = narrow ? (w * .125).clamp(40.0, 90.0) : clampVw(w, 56, 8.4, 150);

    final time = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeTransition(
          opacity: Tween(begin: 1.0, end: .35).animate(_blink),
          child: Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(color: AppColors.c6, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${data.timezone} time · ',
          style: AppType.sans(15, color: AppColors.dim, weight: FontWeight.w500),
        ),
        Text(
          _time,
          style: AppType.sans(15, weight: FontWeight.w500).copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );

    final row = Wrap(
      spacing: 22,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Hover(
          onTap: () => openUrl(data.mail),
          builder: (_, hovered) => Container(
            padding: const EdgeInsets.only(bottom: 2),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.c3, width: 3)),
            ),
            child: Text(
              data.email,
              style: AppType.display(clampVw(w, 22, 2.4, 36)),
            ),
          ),
        ),
        PillButton(
          label: _copied ? 'Copied ✓' : 'Copy email',
          height: 46,
          hPad: 20,
          fontSize: 15,
          onTap: _copy,
        ),
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 10 : 14, narrow ? 78 : 118, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            children: [
              Reveal(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(pad),
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Say hello', style: AppType.sans(16, color: AppColors.dim)),
                      const SizedBox(height: 18),
                      DisplayLines(
                        size: big,
                        blk: AppColors.c1,
                        wrap: true,
                        lines: const [
                          [Seg("Let's make")],
                          [Seg('something')],
                          [Seg('lovely', hl: true), Seg('.', punct: true)],
                        ],
                      ),
                      const SizedBox(height: 30),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Text(
                          'Tell me what you\'re building. I reply within a day, usually with too many ideas.',
                          style: AppType.sans(18, color: AppColors.dim, height: 1.5),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Hover(
                        onTap: () => openUrl(data.contact),
                        builder: (_, hovered) => AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: AppType.sans(
                            16,
                            color: hovered ? AppColors.c2 : AppColors.body,
                            weight: FontWeight.w500,
                          ),
                          child: Text('${data.phone}  ·  ${data.address}'),
                        ),
                      ),
                      const SizedBox(height: 40),
                      if (narrow)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [row, const SizedBox(height: 16), time],
                        )
                      else
                        Row(
                          children: [
                            Expanded(child: row),
                            time,
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              _Footer(data: data, narrow: narrow),
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.data, required this.narrow});

  final PersonalData data;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final links = [
      ('GitHub', data.github),
      ('LinkedIn', data.linkedin),
      ('Facebook', data.facebook),
      ('Résumé', data.cv),
    ];
    final nav = Wrap(
      spacing: 22,
      runSpacing: 14,
      children: [
        for (final l in links)
          Hover(
            onTap: () => openUrl(l.$2),
            builder: (_, hovered) => AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: AppType.sans(
                14,
                weight: FontWeight.w500,
                color: hovered ? AppColors.c2 : AppColors.body,
              ),
              child: Text('${l.$1} ↗'),
            ),
          ),
      ],
    );
    final name = Text(data.name, style: AppType.display(22, tracking: 0));
    final copy = Text(
      '© ${DateTime.now().year} ${data.name}',
      style: AppType.sans(14, color: AppColors.dim, weight: FontWeight.w500),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [name, const SizedBox(height: 20), nav, const SizedBox(height: 20), copy],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [name, nav, copy],
            ),
    );
  }
}
