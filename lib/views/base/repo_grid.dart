// lib/views/base/repo_grid.dart
// A compact grid showing all GitHub repositories with language, name,
// description and a link to the repo.

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class RepoGrid extends StatefulWidget {
  final List<Map<String, String>> repos;
  final String Function(String name) buildUrl;
  final int initialCount;

  const RepoGrid({
    super.key,
    required this.repos,
    required this.buildUrl,
    this.initialCount = 12,
  });

  @override
  State<RepoGrid> createState() => _RepoGridState();
}

class _RepoGridState extends State<RepoGrid> {
  bool _showAll = false;
  String _query = "";
  String _langFilter = "All";

  static const Map<String, Color> _langColors = {
    "Dart": Color(0xFF00B4AB),
    "Java": Color(0xFFB07219),
    "C++": Color(0xFFF34B7D),
    "Python": Color(0xFF3572A5),
    "TypeScript": Color(0xFF3178C6),
    "Other": Color(0xFF9CA3AF),
  };

  List<String> get _languages {
    final set = <String>{"All"};
    for (final r in widget.repos) {
      set.add(r["lang"] ?? "Other");
    }
    return set.toList();
  }

  List<Map<String, String>> get _filtered {
    return widget.repos.where((r) {
      final matchesLang =
          _langFilter == "All" || r["lang"] == _langFilter;
      if (!matchesLang) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return (r["title"] ?? "").toLowerCase().contains(q) ||
          (r["name"] ?? "").toLowerCase().contains(q) ||
          (r["desc"] ?? "").toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _openRepo(String name) async {
    final uri = Uri.parse(widget.buildUrl(name));
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 720;
    final isTablet = width < 1100;
    final crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);

    final accent = Colors.greenAccent.shade400;
    final list = _filtered;
    final visible =
        _showAll ? list : list.take(widget.initialCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row with count + github link
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: accent.withValues(alpha: 0.4)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.folder_copy_rounded,
                      color: accent, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    "${widget.repos.length} public repositories",
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => launchUrl(
                Uri.parse("https://github.com/S4K1L?tab=repositories"),
                mode: LaunchMode.externalApplication,
              ),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: Colors.white.withValues(alpha: 0.25)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.open_in_new_rounded,
                        color: Colors.white70, size: 14),
                    SizedBox(width: 6),
                    Text(
                      "View on GitHub",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Search + language filters
        LayoutBuilder(builder: (context, c) {
          return Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              SizedBox(
                width: isMobile ? c.maxWidth : 280,
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: "Search repositories…",
                    hintStyle: const TextStyle(
                        color: Colors.white38, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: Colors.white54, size: 18),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.45),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: accent.withValues(alpha: 0.3)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: accent.withValues(alpha: 0.3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: accent, width: 1.2),
                    ),
                  ),
                ),
              ),
              ..._languages.map((l) {
                final active = _langFilter == l;
                return InkWell(
                  onTap: () => setState(() => _langFilter = l),
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: active
                          ? accent.withValues(alpha: 0.18)
                          : Colors.white.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active
                            ? accent
                            : Colors.white.withValues(alpha: 0.18),
                        width: active ? 1.2 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (l != "All")
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(right: 6),
                            decoration: BoxDecoration(
                              color: _langColors[l] ?? _langColors["Other"],
                              shape: BoxShape.circle,
                            ),
                          ),
                        Text(
                          l,
                          style: TextStyle(
                            color: active ? accent : Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          );
        }),
        const SizedBox(height: 18),

        // Grid
        LayoutBuilder(builder: (context, c) {
          final cardWidth =
              (c.maxWidth - (crossAxisCount - 1) * 14) / crossAxisCount;
          return Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (int i = 0; i < visible.length; i++)
                SizedBox(
                  width: cardWidth,
                  child: FadeInUp(
                    delay: Duration(milliseconds: 40 * (i % 12)),
                    duration: const Duration(milliseconds: 300),
                    child: _RepoCard(
                      repo: visible[i],
                      langColor: _langColors[visible[i]["lang"]] ??
                          _langColors["Other"]!,
                      onTap: () => _openRepo(visible[i]["name"] ?? ""),
                    ),
                  ),
                ),
            ],
          );
        }),

        if (list.length > widget.initialCount) ...[
          const SizedBox(height: 22),
          Center(
            child: InkWell(
              onTap: () => setState(() => _showAll = !_showAll),
              borderRadius: BorderRadius.circular(30),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 22, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(colors: [
                    accent.withValues(alpha: 0.18),
                    accent.withValues(alpha: 0.02),
                  ]),
                  border: Border.all(
                      color: accent.withValues(alpha: 0.6), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.3),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _showAll
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: accent,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _showAll
                          ? "Show less"
                          : "Show all ${list.length} repositories",
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _RepoCard extends StatefulWidget {
  final Map<String, String> repo;
  final Color langColor;
  final VoidCallback onTap;
  const _RepoCard({
    required this.repo,
    required this.langColor,
    required this.onTap,
  });

  @override
  State<_RepoCard> createState() => _RepoCardState();
}

class _RepoCardState extends State<_RepoCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    final title = widget.repo["title"] ?? widget.repo["name"] ?? "";
    final name = widget.repo["name"] ?? "";
    final lang = widget.repo["lang"] ?? "Other";
    final desc = widget.repo["desc"] ?? "";

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.identity()
            ..translateByDouble(0, _hover ? -4.0 : 0.0, 0, 1),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.black.withValues(alpha: 0.55),
            border: Border.all(
              color: _hover
                  ? accent.withValues(alpha: 0.8)
                  : Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              if (_hover)
                BoxShadow(
                  color: accent.withValues(alpha: 0.25),
                  blurRadius: 20,
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.code_rounded, size: 16, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        shadows: _hover
                            ? [
                                Shadow(
                                    color: accent.withValues(alpha: 0.6),
                                    blurRadius: 10)
                              ]
                            : [],
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: _hover ? 1 : 0.6,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.north_east_rounded,
                      size: 14,
                      color: _hover ? accent : Colors.white54,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  letterSpacing: 1.2,
                  fontFamily: "monospace",
                ),
              ),
              const SizedBox(height: 10),
              Text(
                desc,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: widget.langColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: widget.langColor.withValues(alpha: 0.6),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    lang,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: accent.withValues(alpha: 0.08),
                      border: Border.all(
                          color: accent.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.link_rounded, size: 10, color: accent),
                        const SizedBox(width: 4),
                        Text(
                          "repo",
                          style: TextStyle(
                            color: accent,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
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
