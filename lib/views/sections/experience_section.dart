import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';

/// Work history: one white card per role, newest first.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const _tones = [2, 1, 6];

  @override
  Widget build(BuildContext context) {
    final jobs = PersonalData.instance.workExperience;
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);

    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            children: [
              const Reveal(
                child: SectionHead(
                  label: 'Experience',
                  lines: [
                    [Seg("Where I've")],
                    [Seg('been'), Seg('shipping', hl: true), Seg('.', punct: true)],
                  ],
                ),
              ),
              for (var i = 0; i < jobs.length; i++)
                Padding(
                  padding: EdgeInsets.only(bottom: i < jobs.length - 1 ? 12 : 0),
                  child: Reveal(
                    child: _JobCard(
                      role: jobs[i]['role'] as String,
                      company: jobs[i]['company'] as String,
                      duration: jobs[i]['duration'] as String,
                      tasks: (jobs[i]['tasks'] as List).cast<String>(),
                      place: jobs[i]['place'] as String,
                      about: jobs[i]['about'] as String,
                      tone: AppColors.tone(_tones[i % _tones.length]),
                      w: w,
                      narrow: narrow,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Reveal(child: _EduRow(narrow: narrow)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Education + achievements, side by side on wide screens.
class _EduRow extends StatelessWidget {
  const _EduRow({required this.narrow});

  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final edu = data.education.first;

    Widget tile({required String label, required Color tone, required Widget child}) =>
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(narrow ? 22 : 32),
          decoration: BoxDecoration(
            color: AppColors.paper,
            borderRadius: BorderRadius.circular(narrow ? 22 : 26),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: tone, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 10),
                  Text(label, style: AppType.sans(14, color: AppColors.dim, weight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 22),
              child,
            ],
          ),
        );

    final education = tile(
      label: 'Education',
      tone: AppColors.c5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(edu['degree']!, style: AppType.display(narrow ? 32 : 40, height: 1)),
          const SizedBox(height: 12),
          Text(
            edu['institute']!,
            style: AppType.sans(17, weight: FontWeight.w600, height: 1.35),
          ),
          const SizedBox(height: 6),
          Text(
            '${edu['grad']} · ${edu['place']}',
            style: AppType.sans(14, color: AppColors.dim),
          ),
        ],
      ),
    );

    final achievements = tile(
      label: 'Achievements',
      tone: AppColors.c4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < data.achievements.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i < data.achievements.length - 1 ? 10 : 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 9),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.cycle(i + 3),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      data.achievements[i],
                      style: AppType.sans(16, color: AppColors.body, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    return narrow
        ? Column(children: [education, const SizedBox(height: 12), achievements])
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 4, child: education),
              const SizedBox(width: 12),
              Expanded(flex: 7, child: achievements),
            ],
          );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard({
    required this.role,
    required this.company,
    required this.duration,
    required this.tasks,
    required this.place,
    required this.about,
    required this.tone,
    required this.w,
    required this.narrow,
  });

  final String role;
  final String company;
  final String duration;
  final List<String> tasks;
  final String place;
  final String about;
  final Color tone;
  final double w;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final current = duration.toLowerCase().contains('present');

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: tone,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                  bottomLeft: Radius.circular(8),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (current) ...[
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.c6,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    duration,
                    style: AppType.sans(13, weight: FontWeight.w500, color: AppColors.body),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: narrow ? 22 : 40),
        Text(
          company,
          style: AppType.display(
            narrow ? 32 : clampVw(w, 30, 2.6, 44),
            height: 1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '$place · $about',
          style: AppType.sans(14, color: AppColors.dim, height: 1.45),
        ),
      ],
    );

    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(role, style: AppType.sans(narrow ? 18 : 20, weight: FontWeight.w600, height: 1.3)),
        const SizedBox(height: 16),
        for (var i = 0; i < tasks.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i < tasks.length - 1 ? 10 : 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: tone, shape: BoxShape.circle),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    tasks[i],
                    style: AppType.sans(16, color: AppColors.body, height: 1.55),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(narrow ? 22 : 32),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(narrow ? 22 : 26),
        border: Border.all(color: AppColors.line),
      ),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [left, const SizedBox(height: 24), right],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 4, child: left),
                const SizedBox(width: 48),
                Expanded(flex: 7, child: right),
              ],
            ),
    );
  }
}
