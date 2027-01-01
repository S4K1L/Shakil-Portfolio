import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/launch.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/hover.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';
import 'more_projects.dart';

class WorkSection extends StatefulWidget {
  const WorkSection({super.key});

  @override
  State<WorkSection> createState() => _WorkSectionState();
}

class _WorkSectionState extends State<WorkSection> {
  static const _wide = [true, false, false, true, true, false, false, true];
  static const _tones = [2, 4, 5, 6, 1, 3];

  final data = PersonalData.instance;
  String _filter = 'All';

  List<int> _visible() {
    final cats = data.workFilters[_filter] ?? const [];
    return [
      for (var i = 0; i < data.projects.length; i++)
        if (cats.isEmpty || cats.contains(data.projects[i]['category'])) i,
    ];
  }

  int _count(String f) {
    final cats = data.workFilters[f]!;
    return cats.isEmpty
        ? data.projects.length
        : data.projects.where((p) => cats.contains(p['category'])).length;
  }

  /// Columns a card takes. One left alone on its row fills it.
  int _span(List<int> row, int i) =>
      row.length == 1 ? 12 : (_wide[i % _wide.length] ? 7 : 5);

  /// `grid-auto-flow: dense` on a 12-column grid: each card drops into the
  /// first row that still has room for its span.
  List<List<int>> _pack(List<int> items) {
    final rows = <List<int>>[];
    final used = <int>[];
    for (final i in items) {
      final span = _wide[i % _wide.length] ? 7 : 5;
      var placed = false;
      for (var r = 0; r < rows.length; r++) {
        if (used[r] + span <= 12) {
          rows[r].add(i);
          used[r] += span;
          placed = true;
          break;
        }
      }
      if (!placed) {
        rows.add([i]);
        used.add(span);
      }
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);
    final items = _visible();

    final filters = Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final f in data.workFilters.keys)
          _FilterChip(
            label: f,
            count: _count(f),
            selected: _filter == f,
            onTap: () => setState(() => _filter = f),
          ),
      ],
    );

    Widget card(int i) => _WorkCard(
          project: data.projects[i],
          tone: AppColors.tone(_tones[i % _tones.length]),
          narrow: narrow,
          w: w,
        );

    return Padding(
      padding: EdgeInsets.fromLTRB(
          narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            children: [
              Reveal(
                child: SectionHead(
                  label: 'Selected work',
                  lines: const [
                    [Seg("Work I'm")],
                    [Seg('proud', hl: true), Seg('of.')],
                  ],
                  trailing: filters,
                ),
              ),
              if (narrow)
                Column(
                  children: [
                    for (final i in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Reveal(child: card(i)),
                      ),
                  ],
                )
              else
                Column(
                  children: [
                    for (final row in _pack(items))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (var k = 0; k < row.length; k++) ...[
                              if (k > 0) const SizedBox(width: 12),
                              Expanded(
                                flex: _span(row, row[k]),
                                child: Reveal(
                                  delay: Duration(milliseconds: 120 * k),
                                  child: card(row[k]),
                                ),
                              ),
                            ],
                            // Unfilled columns stay empty, as in the grid.
                            if (row.fold<int>(0, (s, i) => s + _span(row, i)) <
                                12) ...[
                              const SizedBox(width: 12),
                              Spacer(
                                flex: 12 -
                                    row.fold<int>(
                                        0, (s, i) => s + _span(row, i)),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              const Reveal(child: MoreProjects()),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Hover(
      onTap: onTap,
      builder: (_, hovered) {
        final fg = selected
            ? Colors.white
            : (hovered ? AppColors.ink : AppColors.body);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.ink : AppColors.paper,
            borderRadius: BorderRadius.circular(999),
            border: selected ? null : Border.all(color: AppColors.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Text(label,
                    style:
                        AppType.sans(14, color: fg, weight: FontWeight.w500)),
              ),
              const SizedBox(width: 4),
              Text('$count',
                  style: AppType.sans(10, color: fg, weight: FontWeight.w500)),
            ],
          ),
        );
      },
    );
  }
}

class _WorkCard extends StatefulWidget {
  const _WorkCard({
    required this.project,
    required this.tone,
    required this.narrow,
    required this.w,
  });

  final Map<String, dynamic> project;
  final Color tone;
  final bool narrow;
  final double w;

  @override
  State<_WorkCard> createState() => _WorkCardState();
}

class _WorkCardState extends State<_WorkCard> {
  bool _hover = false;
  Offset _pos = Offset.zero;

  String? get _url => (widget.project['url'] ??
      widget.project['store'] ??
      widget.project['github']) as String?;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final year = (p['date'] as String?)?.split('/').last;
    final url = _url;
    final image = p['image'] as String?;
    final mediaH = clampVw(widget.w, 300, 34, 540);
    final titleSize = clampVw(widget.w, 24, 2.2, 34);

    final media = MouseRegion(
      cursor: url == null
          ? MouseCursor.defer
          : (widget.narrow
              ? SystemMouseCursors.click
              : SystemMouseCursors.none),
      onHover: (e) => setState(() => _pos = e.localPosition),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.narrow ? 15 : 18),
        child: Container(
          color: widget.tone,
          child: _Frame(
            narrow: widget.narrow,
            height: mediaH,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedScale(
                  scale: _hover ? 1.04 : 1,
                  duration: const Duration(milliseconds: 1100),
                  curve: kEaseOut,
                  child: image == null
                      ? Center(
                          child: Text(
                            p['name'] as String,
                            style: AppType.display(
                                clampVw(widget.w, 72, 9, 140),
                                color: Colors.white),
                          ),
                        )
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                          // Product screenshots read from the top left.
                          alignment: p['url'] != null
                              ? Alignment.topLeft
                              : Alignment.center,
                          filterQuality: FilterQuality.medium,
                        ),
                ),
                if (!widget.narrow && url != null)
                  Positioned(
                    left: _pos.dx,
                    top: _pos.dy,
                    child: FractionalTranslation(
                      translation: const Offset(-.5, -.5),
                      child: IgnorePointer(
                        child: AnimatedScale(
                          scale: _hover ? 1 : 0,
                          duration: const Duration(milliseconds: 350),
                          curve: kEaseOut,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 11),
                            decoration: BoxDecoration(
                              color: AppColors.ink,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              p['url'] != null ? 'Visit site ↗' : 'View case ↗',
                              style: AppType.sans(14,
                                  color: Colors.white, weight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: url == null ? null : () => openUrl(url),
        child: Container(
          padding: EdgeInsets.all(widget.narrow ? 8 : 10),
          decoration: BoxDecoration(
            color: AppColors.paper,
            borderRadius: BorderRadius.circular(widget.narrow ? 22 : 26),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              media,
              Padding(
                padding: widget.narrow
                    ? const EdgeInsets.fromLTRB(8, 14, 8, 6)
                    : const EdgeInsets.fromLTRB(12, 18, 12, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p['name'] as String,
                            style: AppType.display(titleSize, height: 1),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p['desc'] as String,
                            style: AppType.sans(15,
                                color: AppColors.dim, height: 1.4),
                          ),
                          const SizedBox(height: 2),
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              [p['category'], if (year != null) year]
                                  .join(', '),
                              style: AppType.sans(13,
                                  color: AppColors.faint,
                                  weight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    if (url != null)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 46,
                        height: 46,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _hover ? AppColors.ink : AppColors.bg,
                        ),
                        child: AnimatedRotation(
                          turns: _hover ? .125 : 0,
                          duration: const Duration(milliseconds: 400),
                          curve: kEaseOut,
                          child: Text(
                            '↗',
                            style: AppType.sans(18,
                                color: _hover ? Colors.white : AppColors.ink,
                                height: 1),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 4:3 on narrow screens, a fixed height on wide ones.
class _Frame extends StatelessWidget {
  const _Frame(
      {required this.narrow, required this.height, required this.child});

  final bool narrow;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => narrow
      ? AspectRatio(aspectRatio: 4 / 3, child: child)
      : SizedBox(height: height, width: double.infinity, child: child);
}
