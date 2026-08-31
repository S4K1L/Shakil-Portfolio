import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import '../base/action_button.dart';
import '../base/contact_form.dart';
import '../base/faq_section.dart';
import '../base/hud_panel.dart';
import '../base/section_header.dart';
import '../base/testimonial_section.dart';

class HireMePage extends StatelessWidget {
  const HireMePage({super.key});

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final compact = Breaks.isCompact(context);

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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeInUp(
                child: SectionHeader(
                  index: 1,
                  eyebrow: 'contact',
                  title: compact
                      ? "Let's build\nsomething"
                      : "Let's build something",
                  highlight: 'together.',
                  accent: AppColors.signal,
                  subtitle:
                      'An idea, a half-finished prototype, an MVP stuck in '
                      'staging — send it over. I reply within 24 hours.',
                ),
              ),
              const SizedBox(height: Space.xxl),

              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: Wrap(
                  spacing: Space.md,
                  runSpacing: Space.md,
                  children: [
                    _ContactCard(
                      icon: Icons.mail_outline_rounded,
                      label: 'Email',
                      value: data.email,
                      onTap: () => _launch(data.mail),
                    ),
                    _ContactCard(
                      icon: Icons.call_outlined,
                      label: 'Phone',
                      value: data.phone,
                      onTap: () => _launch(data.contact),
                    ),
                    _ContactCard(
                      icon: Icons.place_outlined,
                      label: 'Based in',
                      value: data.location,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.xxl + 8),

              if (compact)
                Column(
                  children: [
                    ContactForm(toEmail: data.email),
                    const SizedBox(height: Space.lg),
                    TestimonialSection(testimonials: data.testimonials),
                  ],
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: FadeInLeft(
                        child: ContactForm(toEmail: data.email),
                      ),
                    ),
                    const SizedBox(width: Space.lg),
                    Expanded(
                      flex: 5,
                      child: FadeInRight(
                        child: TestimonialSection(
                          testimonials: data.testimonials,
                        ),
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 2,
                  eyebrow: 'channels',
                  title: 'Find me',
                  highlight: 'elsewhere.',
                ),
              ),
              const SizedBox(height: Space.xl),
              Wrap(
                spacing: Space.md,
                runSpacing: Space.md,
                children: [
                  ActionButton(
                    label: 'Email me',
                    icon: Icons.mail_outline_rounded,
                    variant: ActionVariant.primary,
                    onTap: () => _launch(data.mail),
                  ),
                  ActionButton(
                    label: 'LinkedIn',
                    icon: Icons.work_outline_rounded,
                    onTap: () => _launch(data.linkedin),
                  ),
                  ActionButton(
                    label: 'GitHub',
                    icon: Icons.code_rounded,
                    onTap: () => _launch(data.github),
                  ),
                  ActionButton(
                    label: 'Facebook',
                    icon: Icons.facebook_rounded,
                    onTap: () => _launch(data.facebook),
                  ),
                  ActionButton(
                    label: 'Call',
                    icon: Icons.call_outlined,
                    onTap: () => _launch(data.contact),
                  ),
                  ActionButton(
                    label: 'Résumé',
                    icon: Icons.description_outlined,
                    onTap: () => _launch(data.cv),
                  ),
                ],
              ),

              const SizedBox(height: Space.section),

              FadeInUp(
                child: const SectionHeader(
                  index: 3,
                  eyebrow: 'faq',
                  title: 'Questions I get',
                  highlight: 'often.',
                ),
              ),
              const SizedBox(height: Space.xl),
              FaqSection(items: data.faq),

              const SizedBox(height: Space.section),
              const _Footer(),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Contact card ─────────────────────────────────────────────────

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HudPanel(
      onTap: onTap,
      lift: 3,
      bracketLength: 10,
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg + 2,
        vertical: Space.md + 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: AppColors.textLo),
          const SizedBox(width: Space.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label.toUpperCase(),
                style: AppType.label(size: 8.5, color: AppColors.textLo),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: AppType.mono(
                  size: 12,
                  color: AppColors.textHi,
                  tracking: 0.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Footer ───────────────────────────────────────────────────────

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);

    return Column(
      children: [
        const Divider(color: AppColors.line, thickness: Lines.hair),
        const SizedBox(height: Space.xl),
        Text(
          'Clean code, considered design, continuous growth.',
          textAlign: TextAlign.center,
          style: AppType.body(
            size: compact ? 13 : 14.5,
            color: AppColors.textMid,
          ).copyWith(fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: Space.md),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: Space.md,
          runSpacing: Space.xs,
          children: [
            Text(
              '© 2026 SHAKIL MAHMUD',
              style: AppType.label(size: 8.5, color: AppColors.textLo),
            ),
            Text(
              'BUILT WITH FLUTTER',
              style: AppType.label(size: 8.5, color: AppColors.textLo),
            ),
            Text(
              'DHAKA, BANGLADESH',
              style: AppType.label(size: 8.5, color: AppColors.textLo),
            ),
          ],
        ),
        const SizedBox(height: Space.xl),
      ],
    );
  }
}
