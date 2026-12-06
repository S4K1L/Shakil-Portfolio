import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import 'page_scope.dart';

/// Fades and lifts [child] into place the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = .08,
  });

  final Widget child;
  final Duration delay;

  /// Starting offset, as a fraction of the child's own height.
  final double offset;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool _shown = false;
  ScrollController? _scroll;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = PageScope.maybeOf(context);
    if (next != _scroll) {
      _scroll?.removeListener(_check);
      _scroll = next?..addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _scroll?.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (_shown || !mounted) return;
    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return;
    final top = ro.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * .92) {
      _scroll?.removeListener(_check);
      Future.delayed(widget.delay, () {
        if (mounted) setState(() => _shown = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Fade + rise + a hair of scale, so cards settle into place.
    return AnimatedOpacity(
      opacity: _shown ? 1 : 0,
      duration: const Duration(milliseconds: 800),
      curve: kEaseOut,
      child: AnimatedSlide(
        offset: _shown ? Offset.zero : Offset(0, widget.offset),
        duration: const Duration(milliseconds: 1000),
        curve: kEaseOut,
        child: AnimatedScale(
          scale: _shown ? 1 : .97,
          alignment: Alignment.bottomCenter,
          duration: const Duration(milliseconds: 1000),
          curve: kEaseOut,
          child: widget.child,
        ),
      ),
    );
  }
}
