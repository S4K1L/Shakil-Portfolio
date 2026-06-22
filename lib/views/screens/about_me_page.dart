// lib/views/screens/about_me_page.dart
// Rich about page with services, process, skills, experience, education, awards.

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:s4k1l/data/personal_data.dart';
import 'package:s4k1l/views/base/education_widgets.dart';
import 'package:s4k1l/views/base/experience_section.dart';
import 'package:s4k1l/views/base/process_timeline.dart';
import 'package:s4k1l/views/base/section_header.dart';
import 'package:s4k1l/views/base/services_section.dart';
import 'package:s4k1l/views/base/skill_widgets.dart';
import 'package:s4k1l/views/base/tech_marquee.dart';

class AboutMePage extends StatefulWidget {
  const AboutMePage({super.key});

  @override
  State<AboutMePage> createState() => _AboutMePageState();
}

class _AboutMePageState extends State<AboutMePage> {
  final data = PersonalData();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;
    final horizontal = isMobile ? 20.0 : 48.0;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: 28,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── ABOUT INTRO ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// who i am",
                  title: "About Me",
                  subtitle:
                      "A product-minded Flutter developer from Dhaka, Bangladesh. "
                      "I obsess over the 1% details that separate shipped apps from great apps — "
                      "from animation timing to architecture, from error states to edge cases.",
                ),
              ),

              const SizedBox(height: 36),

              // ─── SERVICES ───
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: const SectionHeader(
                  eyebrow: "// what i do",
                  title: "Services",
                  subtitle:
                      "End-to-end mobile products — from the first Figma frame to the Play Store release.",
                ),
              ),
              const SizedBox(height: 18),
              FadeInUp(
                delay: const Duration(milliseconds: 150),
                child: ServicesSection(services: data.services),
              ),

              const SizedBox(height: 48),

              // ─── PROCESS ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// how i work",
                  title: "My Process",
                  subtitle:
                      "A clear, predictable workflow — so you always know what happens next.",
                ),
              ),
              const SizedBox(height: 18),
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: ProcessTimeline(steps: data.process),
              ),

              const SizedBox(height: 48),

              // ─── SKILLS ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// stack",
                  title: "Skills & Tools",
                  subtitle:
                      "The tools I reach for daily — the fundamentals I trust under pressure.",
                ),
              ),
              const SizedBox(height: 18),
              SkillsSection(skills: data.skills),

              const SizedBox(height: 28),

              // ─── TECH MARQUEE ───
              Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: Colors.greenAccent.withValues(alpha: 0.25)),
                ),
                child: TechMarquee(
                  items: data.techStack,
                  reverse: true,
                  speed: 12,
                ),
              ),

              const SizedBox(height: 48),

              // ─── EXPERIENCE ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// career",
                  title: "Work Experience",
                  subtitle:
                      "Companies I've helped ship mobile products with.",
                ),
              ),
              const SizedBox(height: 18),
              WorkExperienceSection(workExperience: data.workExperience),

              const SizedBox(height: 32),

              // ─── EDUCATION ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// degree",
                  title: "Education",
                ),
              ),
              const SizedBox(height: 18),
              EducationSection(education: data.education),

              const SizedBox(height: 32),

              // ─── ACHIEVEMENTS ───
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// wins",
                  title: "Achievements",
                  subtitle:
                      "A few highlights from competitions and showcases.",
                ),
              ),
              const SizedBox(height: 18),
              _AchievementsGrid(achievements: data.achievements),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementsGrid extends StatelessWidget {
  final List<String> achievements;
  const _AchievementsGrid({required this.achievements});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = 1;
    if (width > 1100) {
      crossAxisCount = 3;
    } else if (width > 700) {
      crossAxisCount = 2;
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: achievements.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 84,
      ),
      itemBuilder: (_, i) => FadeInUp(
        delay: Duration(milliseconds: 60 * i),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white.withValues(alpha: 0.03),
            border:
                Border.all(color: Colors.greenAccent.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.greenAccent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: Colors.greenAccent.withValues(alpha: 0.3)),
                ),
                child: const Icon(Icons.emoji_events_rounded,
                    color: Colors.greenAccent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  achievements[i],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
