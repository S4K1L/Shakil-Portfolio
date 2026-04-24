// lib/views/screens/hire_me_page.dart
// Conversion-focused contact page: testimonials, contact form, FAQ, links.

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:s4k1l/data/personal_data.dart';
import 'package:s4k1l/views/base/contact_form.dart';
import 'package:s4k1l/views/base/faq_section.dart';
import 'package:s4k1l/views/base/glitch_text.dart';
import 'package:s4k1l/views/base/section_header.dart';
import 'package:s4k1l/views/base/testimonial_section.dart';
import 'package:url_launcher/url_launcher.dart';

class HireMePage extends StatelessWidget {
  const HireMePage({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = PersonalData();
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;
    final accent = Colors.greenAccent.shade400;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding:
          EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero
              Center(
                child: Column(
                  children: [
                    FadeInDown(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(30),
                          border:
                              Border.all(color: accent.withValues(alpha: 0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bolt_rounded, color: accent, size: 14),
                            const SizedBox(width: 6),
                            Text(
                              "AVAILABLE FOR NEW PROJECTS",
                              style: TextStyle(
                                color: accent,
                                fontSize: 11,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FadeInUp(
                      child: GlitchText(
                        text: "Let's Build Something Great!",
                        textStyle: TextStyle(
                          fontSize: isMobile ? 30 : 52,
                          fontWeight: FontWeight.bold,
                        ),
                        randomLetterSwitch: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    FadeInUp(
                      delay: const Duration(milliseconds: 150),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 700),
                        child: Text(
                          "Got an idea? A half-finished prototype? An MVP stuck in staging? "
                          "I'd love to hear about it. Send me a message below or reach out on your favorite channel.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: isMobile ? 14 : 16,
                            height: 1.55,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 44),

              // Contact methods quick row
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _ContactChip(
                      icon: Icons.email_outlined,
                      title: "Email",
                      value: data.email,
                      onTap: () => _launch(data.mail),
                    ),
                    _ContactChip(
                      icon: Icons.phone_rounded,
                      title: "Call",
                      value: data.phone,
                      onTap: () => _launch(data.contact),
                    ),
                    _ContactChip(
                      icon: Icons.location_on_outlined,
                      title: "Location",
                      value: data.location,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // Form + testimonial grid
              isMobile
                  ? Column(
                      children: [
                        FadeInLeft(
                          child: ContactForm(toEmail: data.email),
                        ),
                        const SizedBox(height: 20),
                        FadeInRight(
                          child: TestimonialSection(
                              testimonials: data.testimonials),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: FadeInLeft(
                            child: ContactForm(toEmail: data.email),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          flex: 5,
                          child: FadeInRight(
                            child: TestimonialSection(
                                testimonials: data.testimonials),
                          ),
                        ),
                      ],
                    ),

              const SizedBox(height: 60),

              // Connect links
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// channels",
                  title: "Let's Connect",
                  subtitle:
                      "Pick your preferred channel — I usually reply within 24 hours.",
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _contactButton(Icons.email_outlined, "Email Me",
                      () => _launch(data.mail)),
                  _contactButton(
                      Icons.link, "LinkedIn", () => _launch(data.linkedin)),
                  _contactButton(
                      Icons.code_rounded, "GitHub", () => _launch(data.github)),
                  _contactButton(
                      Icons.facebook, "Facebook", () => _launch(data.facebook)),
                  _contactButton(
                      Icons.phone_rounded, "Call Me", () => _launch(data.contact)),
                  _contactButton(Icons.picture_as_pdf_rounded, "View CV",
                      () => _launch(data.cv)),
                ],
              ),

              const SizedBox(height: 60),

              // FAQ
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// faq",
                  title: "Frequently Asked",
                  subtitle:
                      "Answers to the questions clients ask me most often.",
                ),
              ),
              const SizedBox(height: 20),
              FaqSection(items: data.faq),

              const SizedBox(height: 60),

              // Footer
              Divider(color: Colors.white.withValues(alpha: 0.1), thickness: 0.6),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Text(
                      "\"Clean Code, Creative Design, and Continuous Growth.\"",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isMobile ? 13 : 15,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "© 2026 Shakil Mahmud · Crafted with Flutter · Made in Bangladesh",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.35),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactButton(IconData icon, String label, VoidCallback onTap) {
    return _HireChip(icon: icon, label: label, onTap: onTap);
  }
}

class _ContactChip extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;
  const _ContactChip({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });
  @override
  State<_ContactChip> createState() => _ContactChipState();
}

class _ContactChipState extends State<_ContactChip> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: _hover
                ? accent.withValues(alpha: 0.1)
                : Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: accent.withValues(alpha: _hover ? 0.9 : 0.35)),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.3),
                      blurRadius: 18,
                      spreadRadius: 1,
                    )
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: accent, size: 18),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HireChip extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HireChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  @override
  State<_HireChip> createState() => _HireChipState();
}

class _HireChipState extends State<_HireChip> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(10),
            border:
                Border.all(color: accent.withValues(alpha: _hover ? 0.9 : 0.5)),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.3),
                      blurRadius: 14,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, color: accent, size: 18),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
