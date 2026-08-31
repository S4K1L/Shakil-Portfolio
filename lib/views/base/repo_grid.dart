import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';
import 'hud_panel.dart';

/// Searchable, language-filterable list of repositories.
class RepoGrid extends StatefulWidget {
  const RepoGrid({
    super.key,
    required this.repos,
    required this.buildUrl,
    required this.profileUrl,
    required this.totalCount,
    this.initialCount = 9,
  });

  final List<Map<String, String>> repos;
  final String Function(String name) buildUrl;
  final String profileUrl;

  /// Total public repositories on the profile, so the header can say how much
  /// of the whole this curated list represents.
  final int totalCount;

  final int initialCount;

  @override
  State<RepoGrid> createState() => _RepoGridState();
}

class _RepoGridState extends State<RepoGrid> {
  final TextEditingController _search = TextEditingController();
  bool _showAll = false;
  String _query = '';
  String _lang = 'All';

  static const _langColors = <String, Color>{
    'Dart': Color(0xFF22E7C8),
    'TypeScript': Color(0xFF6D6BFF),
    'Java': Color(0xFFFFC65C),
    'C++': Color(0xFFFF8A65),
    'Python': Color(0xFF7DB3FF),
    'Other': Color(0xFF5C6478),
  };

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<String> get _languages {
    final set = <String>{'All'};
    for (final r in widget.repos) {
      set.add(r['lang'] ?? 'Other');
    }
    return set.toList();
  }

  List<Map<String, String>> get _filtered {
    final q = _query.trim().toLowerCase();
    return widget.repos.where((r) {
      if (_lang != 'All' && r['lang'] != _lang) return false;
      if (q.isEmpty) return true;
      return '${r['title']} ${r['name']} ${r['desc']}'
          .toLowerCase()
          .contains(q);
    }).toList();
  }

  Future<void> _open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 720;
    final columns = compact ? 1 : (width < Breaks.medium ? 2 : 3);

    final matches = _filtered;
    final visible =
        _showAll ? matches : matches.take(widget.initialCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: Space.md,
          runSpacing: Space.md,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: compact ? double.infinity : 300,
              child: _SearchField(
                controller: _search,
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            for (final l in _languages)
              _LangChip(
                label: l,
                color: _langColors[l] ?? _langColors['Other']!,
                active: _lang == l,
                onTap: () => setState(() => _lang = l),
              ),
          ],
        ),
        const SizedBox(height: Space.lg),

        Row(
          children: [
            Text(
              'SHOWING ${matches.length} OF ${widget.totalCount}+ PUBLIC REPOS',
              style: AppType.label(size: 9, color: AppColors.textLo),
            ),
            const Spacer(),
            _TextLink(
              label: 'All on GitHub',
              icon: Icons.north_east_rounded,
              onTap: () => _open(widget.profileUrl),
            ),
          ],
        ),
        const SizedBox(height: Space.md),

        if (matches.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.xxl),
            child: Text(
              'No repositories match "$_query".',
              style: AppType.mono(size: 12, color: AppColors.textLo),
            ),
          )
        else
          LayoutBuilder(
            builder: (_, c) {
              final cardWidth =
                  (c.maxWidth - (columns - 1) * Space.md) / columns;
              return Wrap(
                spacing: Space.md,
                runSpacing: Space.md,
                children: [
                  for (var i = 0; i < visible.length; i++)
                    SizedBox(
                      width: cardWidth,
                      child: FadeInUp(
                        delay: Motion.stagger(i, step: 35, cap: 9),
                        duration: Motion.base,
                        child: _RepoCard(
                          repo: visible[i],
                          langColor:
                              _langColors[visible[i]['lang']] ??
                                  _langColors['Other']!,
                          onTap: () => _open(
                            widget.buildUrl(visible[i]['name']!),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

        if (matches.length > widget.initialCount) ...[
          const SizedBox(height: Space.xl),
          Center(
            child: _TextLink(
              label: _showAll
                  ? 'Show fewer'
                  : 'Show all ${matches.length}',
              icon: _showAll
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              onTap: () => setState(() => _showAll = !_showAll),
            ),
          ),
        ],
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: Radii.controlAll,
      borderSide: BorderSide(color: AppColors.line),
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: AppType.mono(size: 12, color: AppColors.textHi, tracking: 0.3),
      cursorColor: AppColors.signal,
      cursorWidth: 1.5,
      decoration: InputDecoration(
        hintText: 'search repositories',
        hintStyle: AppType.mono(size: 12, color: AppColors.textLo,
            tracking: 0.3),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: AppColors.textLo,
          size: 16,
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 38),
        filled: true,
        fillColor: AppColors.card,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.md,
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: const OutlineInputBorder(
          borderRadius: Radii.controlAll,
          borderSide: BorderSide(color: AppColors.signal),
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  const _LangChip({
    required this.label,
    required this.color,
    required this.active,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: active ? AppColors.raised : Colors.transparent,
            borderRadius: Radii.controlAll,
            border: Border.all(
              color: active ? AppColors.lineHi : AppColors.line,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (label != 'All') ...[
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(right: 7),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
              Text(
                label.toUpperCase(),
                style: AppType.label(
                  size: 9,
                  color: active ? AppColors.textHi : AppColors.textLo,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RepoCard extends StatelessWidget {
  const _RepoCard({
    required this.repo,
    required this.langColor,
    required this.onTap,
  });

  final Map<String, String> repo;
  final Color langColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HudPanel(
      onTap: onTap,
      accent: langColor,
      lift: 3,
      bracketLength: 10,
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  repo['title'] ?? repo['name']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.display(
                    size: 14.5,
                    weight: FontWeight.w600,
                    tracking: -0.2,
                    height: 1.3,
                  ),
                ),
              ),
              const Icon(
                Icons.north_east_rounded,
                size: 13,
                color: AppColors.textLo,
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            repo['name']!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppType.mono(size: 9, tracking: 0.4),
          ),
          const SizedBox(height: Space.md),
          Text(
            repo['desc'] ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppType.body(size: 12.5, height: 1.5),
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: langColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                (repo['lang'] ?? 'Other').toUpperCase(),
                style: AppType.label(size: 8.5, color: AppColors.textLo),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TextLink extends StatefulWidget {
  const _TextLink({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<_TextLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final color = _hover ? AppColors.signal : AppColors.textMid;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label.toUpperCase(),
              style: AppType.label(size: 9.5, color: color),
            ),
            const SizedBox(width: 5),
            Icon(widget.icon, size: 13, color: color),
          ],
        ),
      ),
    );
  }
}
