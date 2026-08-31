import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

/// Career timeline. A single continuous spine on the left with a marker per
/// role; the current role is marked in the signal colour, older roles sit
/// quietly on the same line.
class WorkExperienceSection extends StatelessWidget {
  const WorkExperienceSection({super.key, required this.workExperience});

  final List<Map<String, dynamic>> workExperience;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < workExperience.length; i++)
          FadeInUp(
            delay: Motion.stagger(i, step: 70),
            child: _Role(
              exp: workExperience[i],
              isFirst: i == 0,
              isLast: i == workExperience.length - 1,
            ),
          ),
      ],
    );
  }
}

class _Role extends StatefulWidget {
  const _Role({
    required this.exp,
    required this.isFirst,
    required this.isLast,
  });

  final Map<String, dynamic> exp;
  final bool isFirst;
  final bool isLast;

  @override
  State<_Role> createState() => _RoleState();
}

class _RoleState extends State<_Role> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final compact = Breaks.isCompact(context);
    final marker = widget.isFirst ? AppColors.signal : AppColors.accent;
    final tasks = List<String>.from(widget.exp['tasks'] ?? const []);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 26,
            child: Column(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.isFirst ? marker : AppColors.background,
                    border: Border.all(color: marker, width: 1.4),
                    boxShadow: widget.isFirst
                        ? [
                            BoxShadow(
                              color: marker.withValues(alpha: 0.5),
                              blurRadius: 10,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                ),
                if (!widget.isLast)
                  Expanded(
                    child: Container(
                      width: Lines.hair,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      color: AppColors.line,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: Space.lg),
          Expanded(
            child: MouseRegion(
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: Padding(
                padding:
                    EdgeInsets.only(bottom: widget.isLast ? 0 : Space.xxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flex(
                      direction: compact ? Axis.vertical : Axis.horizontal,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: compact ? 0 : 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.exp['company'] as String,
                                style: AppType.display(
                                  size: 19,
                                  weight: FontWeight.w600,
                                  tracking: -0.3,
                                  height: 1.25,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                widget.exp['role'] as String,
                                style: AppType.body(
                                  size: 13,
                                  color: _hover
                                      ? AppColors.signalDim
                                      : AppColors.accentDim,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: compact ? Space.sm : 0,
                          width: compact ? 0 : Space.md,
                        ),
                        Text(
                          (widget.exp['duration'] as String).toUpperCase(),
                          style:
                              AppType.label(size: 9, color: AppColors.textLo),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    for (final task in tasks)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 9),
                              child: Container(
                                width: 12,
                                height: Lines.hair,
                                color: AppColors.lineHi,
                              ),
                            ),
                            const SizedBox(width: Space.md),
                            Expanded(
                              child: Text(
                                task,
                                style: AppType.body(size: 13, height: 1.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
