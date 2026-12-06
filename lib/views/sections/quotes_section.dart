import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/hover.dart';
import '../widgets/reveal.dart';

/// "Kind words": one big coloured tile that cycles through testimonials.
class QuotesSection extends StatefulWidget {
  const QuotesSection({super.key});

  @override
  State<QuotesSection> createState() => _QuotesSectionState();
}

class _QuotesSectionState extends State<QuotesSection> {
  final data = PersonalData.instance;
  int _i = 0;

  void _go(int d) {
    final n = data.testimonials.length;
    setState(() => _i = (_i + d + n) % n);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final q = data.testimonials[_i];
    final bg = AppColors.tone(data.testimonialTones[_i % data.testimonialTones.length]);
    final dark = AppColors.isDarkTone(bg);
    final fg = dark ? Colors.white : AppColors.ink;
    final pad = clampVw(w, 28, 5, 80);
    final textSize = clampVw(w, 28, 3.6, 58);

    final who = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(q['name']!, style: AppType.sans(18, color: fg, weight: FontWeight.w600)),
        const SizedBox(height: 2),
        Text(
          q['role']!,
          style: AppType.sans(14, color: fg.withValues(alpha: .75), weight: FontWeight.w500),
        ),
      ],
    );
    final nav = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${_i + 1} of ${data.testimonials.length}',
          style: AppType.sans(14, color: fg, weight: FontWeight.w500),
        ),
        const SizedBox(width: 20),
        _RoundButton(icon: Icons.arrow_back_rounded, onTap: () => _go(-1)),
        const SizedBox(width: 10),
        _RoundButton(icon: Icons.arrow_forward_rounded, onTap: () => _go(1)),
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Reveal(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              padding: EdgeInsets.all(pad),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 800),
                    style: AppType.sans(
                      16,
                      color: dark ? const Color(0xBFFFFFFF) : AppColors.dim,
                    ),
                    child: const Text('Kind words'),
                  ),
                  const SizedBox(height: 26),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 1200,
                      minHeight: textSize * 1.12 * (narrow ? 5.2 : 3.5),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      switchInCurve: kEaseOut,
                      layoutBuilder: (cur, prev) => Stack(
                        alignment: Alignment.topLeft,
                        children: [...prev, if (cur != null) cur],
                      ),
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: SlideTransition(
                          position: Tween(
                            begin: const Offset(0, .05),
                            end: Offset.zero,
                          ).animate(a),
                          child: child,
                        ),
                      ),
                      child: Align(
                        key: ValueKey(_i),
                        alignment: Alignment.topLeft,
                        child: Text(
                          '“${q['quote']}”',
                          style: AppType.display(textSize, color: fg, height: 1.12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: narrow ? 30 : 50),
                  if (narrow)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [who, const SizedBox(height: 30), nav],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [who, nav],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Hover(
      onTap: onTap,
      builder: (_, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: hovered ? AppColors.ink : const Color(0xE6FFFFFF),
        ),
        child: Icon(icon, size: 20, color: hovered ? Colors.white : AppColors.ink),
      ),
    );
  }
}
