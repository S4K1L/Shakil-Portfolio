import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/display_lines.dart';
import '../widgets/reveal.dart';
import '../widgets/section_head.dart';
import 'service_stage.dart';

/// "What I do": a list of services beside a stage that acts out the selected
/// one. Wide screens step through them until the visitor takes over; narrow
/// screens open the stage inside the selected row.
class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection>
    with SingleTickerProviderStateMixin {
  final _tiles = PersonalData.instance.serviceTiles;

  /// Fills the selected row's rule, then moves to the next service.
  late final AnimationController _auto = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  )..addStatusListener((status) {
      if (status != AnimationStatus.completed) return;
      setState(() => _selected = (_selected + 1) % _tiles.length);
      _auto.forward(from: 0);
    });

  int _selected = 0;
  bool _takenOver = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // No auto-advance on narrow screens: rows changing height would shift the
    // page under the reader's thumb.
    final run = !_takenOver &&
        !Breaks.tablet(MediaQuery.sizeOf(context).width) &&
        !MediaQuery.disableAnimationsOf(context);
    if (!run) {
      _auto.stop();
    } else if (!_auto.isAnimating) {
      _auto.forward();
    }
  }

  @override
  void dispose() {
    _auto.dispose();
    super.dispose();
  }

  void _select(int i) {
    _auto.stop();
    setState(() {
      _takenOver = true;
      _selected = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final narrow = Breaks.tablet(w);

    final list = Column(
      children: [
        for (var i = 0; i < _tiles.length; i++)
          _Row(
            tile: _tiles[i],
            index: i,
            selected: i == _selected,
            progress: _takenOver || narrow ? null : _auto,
            narrow: narrow,
            w: w,
            onTap: () => _select(i),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
          narrow ? 10 : 14, narrow ? 90 : 130, narrow ? 10 : 14, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1600),
          child: Column(
            children: [
              const Reveal(
                child: SectionHead(
                  label: 'What I do',
                  lines: [
                    [Seg('Four things')],
                    [Seg('I'), Seg('love', hl: true), Seg('doing.')],
                  ],
                ),
              ),
              if (narrow)
                list
              else
                Reveal(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: list),
                      const SizedBox(width: 14),
                      Expanded(
                        flex: 6,
                        child: SizedBox(
                          height: 640,
                          child: ServiceStage(
                            index: _selected,
                            tone: _tiles[_selected]['tone'] as int,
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

class _Row extends StatelessWidget {
  const _Row({
    required this.tile,
    required this.index,
    required this.selected,
    required this.progress,
    required this.narrow,
    required this.w,
    required this.onTap,
  });

  final Map<String, dynamic> tile;
  final int index;
  final bool selected;
  final Animation<double>? progress;
  final bool narrow;
  final double w;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tone = AppColors.tone(tile['tone'] as int);
    final onTone = AppColors.isDarkTone(tone) ? Colors.white : AppColors.ink;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? AppColors.paper : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            splashFactory: NoSplash.splashFactory,
            hoverColor: const Color(0x80FFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: narrow ? 16 : 22, vertical: 18),
                  child: Row(
                    children: [
                      Text('0${index + 1}',
                          style: AppType.mono(13, color: AppColors.dim)),
                      SizedBox(width: narrow ? 14 : 20),
                      Expanded(
                        child: Text(
                          tile['title'] as String,
                          style: AppType.display(clampVw(w, 30, 3.4, 52),
                              height: 1),
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 42,
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected ? tone : AppColors.paper,
                        ),
                        child: AnimatedRotation(
                          turns: selected ? .125 : 0,
                          duration: const Duration(milliseconds: 400),
                          curve: kEaseOut,
                          child: Icon(Icons.add,
                              size: 22,
                              color: selected ? onTone : AppColors.ink),
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 500),
                  curve: kEaseOut,
                  alignment: Alignment.topCenter,
                  child: selected ? _details() : const SizedBox(height: 0),
                ),
                _rule(tone),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _details() {
    return Padding(
      padding: EdgeInsets.fromLTRB(narrow ? 16 : 22, 0, narrow ? 16 : 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tile['text'] as String,
            style: AppType.sans(16, color: AppColors.body, height: 1.5),
          ),
          const SizedBox(height: 14),
          for (final point in tile['points'] as List<String>)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 6, right: 10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.tone(tile['tone'] as int),
                    ),
                  ),
                  Expanded(
                    child: Text(point, style: AppType.sans(14, height: 1.4)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final item in tile['items'] as List<String>)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(item,
                      style: AppType.sans(13, weight: FontWeight.w500)),
                ),
            ],
          ),
          if (narrow) ...[
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: ServiceStage.size.aspectRatio,
              child: ServiceStage(index: index, tone: tile['tone'] as int),
            ),
          ],
        ],
      ),
    );
  }

  /// Hairline under the row; while auto-advancing it fills in the row's tone.
  Widget _rule(Color tone) {
    if (!selected || progress == null) {
      return const ColoredBox(
          color: AppColors.line, child: SizedBox(height: 1));
    }
    return AnimatedBuilder(
      animation: progress!,
      builder: (_, __) => LinearProgressIndicator(
        value: progress!.value,
        minHeight: 3,
        color: tone,
        backgroundColor: AppColors.line,
      ),
    );
  }
}
