// lib/views/screens/projects_page.dart
// Projects showcase with category filter tabs and upgraded cards.

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:s4k1l/data/personal_data.dart';
import 'package:s4k1l/views/base/project_card.dart';
import 'package:s4k1l/views/base/repo_grid.dart';
import 'package:s4k1l/views/base/section_header.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  final data = PersonalData();
  String _activeCategory = "All";
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (var project in data.projects) {
        if (!mounted) return;
        precacheImage(AssetImage(project['image']), context);
      }
    });
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  List<Map<String, dynamic>> get _filtered {
    if (_activeCategory == "All") return data.projects;
    return data.projects
        .where((p) => (p["category"] ?? "") == _activeCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;

    int crossAxisCount = 1;
    if (width > 1400) {
      crossAxisCount = 3;
    } else if (width > 920) {
      crossAxisCount = 2;
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding:
          EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// portfolio",
                  title: "Featured Projects",
                  subtitle:
                      "A curated set of apps I've architected, built and shipped — "
                      "spanning social, AI, eCommerce, wellness, and mobility.",
                ),
              ),
              const SizedBox(height: 24),

              // Filter tabs
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: _CategoryTabs(
                  categories: data.categories,
                  active: _activeCategory,
                  onTap: (c) => setState(() => _activeCategory = c),
                ),
              ),
              const SizedBox(height: 22),

              // Project grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filtered.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 22,
                  mainAxisSpacing: 22,
                  mainAxisExtent: 440,
                ),
                itemBuilder: (context, index) {
                  final p = _filtered[index];
                  return FadeInUp(
                    delay: Duration(milliseconds: 60 * index),
                    child: ProjectCard(
                      name: p["name"] ?? "",
                      desc: p["desc"] ?? "",
                      image: p["image"] ?? "",
                      category: p["category"] ?? "",
                      date: p["date"] ?? "",
                      tech: List<String>.from(p["tech"] ?? []),
                      features: List<String>.from(p["features"] ?? []),
                      featured: p["featured"] == true,
                      onGitHubTap: () => _launch(p["github"]),
                      onStoreTap: p["store"] != null
                          ? () => _launch(p["store"])
                          : null,
                      onPreview: () =>
                          _showPreviewDialog(context, p),
                    ),
                  );
                },
              ),

              const SizedBox(height: 64),

              // All GitHub repositories
              FadeInUp(
                child: const SectionHeader(
                  eyebrow: "// open source",
                  title: "All Repositories",
                  subtitle:
                      "Every public project from my GitHub — apps, experiments, "
                      "IoT builds and academic work. Click any card to open it on GitHub.",
                ),
              ),
              const SizedBox(height: 18),
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: RepoGrid(
                  repos: data.githubRepos,
                  buildUrl: data.repoUrl,
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  void _showPreviewDialog(BuildContext context, Map<String, dynamic> p) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (_) => _ProjectPreviewDialog(
        project: p,
        onLaunch: _launch,
      ),
    );
  }
}

class _CategoryTabs extends StatelessWidget {
  final List<String> categories;
  final String active;
  final ValueChanged<String> onTap;

  const _CategoryTabs({
    required this.categories,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: categories.map((c) {
        final isActive = c == active;
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => onTap(c),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: isActive
                    ? Colors.greenAccent.withValues(alpha: 0.12)
                    : Colors.white.withValues(alpha: 0.03),
                border: Border.all(
                  color: Colors.greenAccent.withValues(
                      alpha: isActive ? 0.9 : 0.3),
                  width: 1,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: Colors.greenAccent.withValues(alpha: 0.3),
                          blurRadius: 16,
                          spreadRadius: 1,
                        ),
                      ]
                    : [],
              ),
              child: Text(
                c.toUpperCase(),
                style: TextStyle(
                  color: isActive ? Colors.greenAccent : Colors.white70,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ProjectPreviewDialog extends StatelessWidget {
  final Map<String, dynamic> project;
  final Future<void> Function(String) onLaunch;
  const _ProjectPreviewDialog({
    required this.project,
    required this.onLaunch,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: 40,
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 920, maxHeight: 720),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.black.withValues(alpha: 0.95),
          border: Border.all(color: accent.withValues(alpha: 0.4)),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: 0.3),
              blurRadius: 40,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Stack(
                children: [
                  SizedBox(
                    height: 280,
                    width: double.infinity,
                    child: Image.asset(
                      project["image"] ?? "",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 280,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withValues(alpha: 0.6),
                            border: Border.all(color: accent),
                          ),
                          child: const Icon(Icons.close, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 20,
                    right: 20,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            project["name"] ?? "",
                            style: TextStyle(
                              color: accent,
                              fontSize: isMobile ? 22 : 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: accent.withValues(alpha: 0.6)),
                          ),
                          child: Text(
                            (project["category"] ?? "").toString().toUpperCase(),
                            style: TextStyle(
                              color: accent,
                              fontSize: 11,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project["desc"] ?? "",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _Header(title: "TECH STACK"),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List<String>.from(project["tech"] ?? [])
                            .map((t) => _Chip(text: t))
                            .toList(),
                      ),
                      const SizedBox(height: 20),
                      _Header(title: "KEY FEATURES"),
                      const SizedBox(height: 10),
                      ...List<String>.from(project["features"] ?? []).map(
                        (f) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  color: accent, size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  f,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _ActionBtn(
                            icon: Icons.code_rounded,
                            label: "GITHUB",
                            onTap: () => onLaunch(project["github"]),
                          ),
                          if (project["store"] != null)
                            _ActionBtn(
                              icon: Icons.shop_rounded,
                              label: "VIEW ON STORE",
                              primary: true,
                              onTap: () => onLaunch(project["store"]),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  const _Header({required this.title});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20, height: 2, color: Colors.greenAccent,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.greenAccent,
            fontSize: 12,
            letterSpacing: 2.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.5)),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;
  const _ActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: primary
                ? LinearGradient(colors: [accent, accent.withValues(alpha: 0.6)])
                : null,
            color: primary ? null : Colors.white.withValues(alpha: 0.04),
            border: Border.all(color: accent, width: 1),
            boxShadow: primary
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.5),
                      blurRadius: 16,
                      spreadRadius: 1,
                    )
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 16, color: primary ? Colors.black : accent),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: primary ? Colors.black : accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
