import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/launch.dart';
import '../../utils/theme/theme.dart';
import '../widgets/hover.dart';
import '../widgets/pill_button.dart';

/// A compact index of the public repositories that don't have a card above.
class MoreProjects extends StatefulWidget {
  const MoreProjects({super.key});

  @override
  State<MoreProjects> createState() => _MoreProjectsState();
}

class _MoreProjectsState extends State<MoreProjects> {
  static const _preview = 9;

  final data = PersonalData.instance;
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final featured = [
      for (final p in data.projects)
        if (p['github'] != null) p['github'] as String,
    ];
    final repos = [
      for (final r in data.githubRepos)
        if (!featured.contains('${data.repoUrl(r['name']!)}.git')) r,
    ];
    final shown = _all ? repos : repos.take(_preview).toList();
    final w = MediaQuery.sizeOf(context).width;
    final cols = Breaks.phone(w) ? 1 : (Breaks.navCollapsed(w) ? 2 : 3);

    return Padding(
      padding: const EdgeInsets.only(top: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('And many more', style: AppType.display(clampVw(w, 30, 3, 46))),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (_, box) {
              final width = (box.maxWidth - 8 * (cols - 1)) / cols;
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final r in shown)
                    SizedBox(
                      width: width,
                      child: _Repo(repo: r, url: data.repoUrl(r['name']!)),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (repos.length > _preview)
                PillButton(
                  label: _all ? 'Show fewer' : 'Show all ${repos.length}',
                  onTap: () => setState(() => _all = !_all),
                ),
              PillButton(
                label: 'Everything on GitHub',
                onTap: () => openUrl(data.github),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Repo extends StatelessWidget {
  const _Repo({required this.repo, required this.url});

  final Map<String, String> repo;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Hover(
      onTap: () => openUrl(url),
      builder: (_, hovered) {
        final fg = hovered ? Colors.white : AppColors.ink;
        final sub = hovered ? const Color(0xB3FFFFFF) : AppColors.dim;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 112,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: hovered ? AppColors.ink : AppColors.paper,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      repo['title']!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          AppType.sans(16, color: fg, weight: FontWeight.w600),
                    ),
                  ),
                  Text(repo['lang']!, style: AppType.mono(11, color: sub)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                repo['desc']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppType.sans(13, color: sub, height: 1.4),
              ),
            ],
          ),
        );
      },
    );
  }
}
