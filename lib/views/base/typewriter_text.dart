import 'dart:async';

import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';

/// Types a phrase, holds, deletes, moves to the next.
///
/// The caret is a mono block that blinks on its own controller, so it keeps
/// pulsing during the hold and never freezes mid-phrase.
class TypewriterText extends StatefulWidget {
  const TypewriterText({
    super.key,
    required this.phrases,
    this.textStyle,
    this.typeSpeed = const Duration(milliseconds: 62),
    this.deleteSpeed = const Duration(milliseconds: 30),
    this.holdDuration = const Duration(milliseconds: 1500),
    this.caretColor = AppColors.signal,
    this.prefix = '',
  });

  final List<String> phrases;
  final TextStyle? textStyle;
  final Duration typeSpeed;
  final Duration deleteSpeed;
  final Duration holdDuration;
  final Color caretColor;
  final String prefix;

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  int _phrase = 0;
  int _chars = 0;
  bool _deleting = false;
  Timer? _timer;

  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
  )..repeat(reverse: true);

  @override
  void initState() {
    super.initState();
    _tick();
  }

  void _tick() {
    final phrase = widget.phrases[_phrase];

    if (!_deleting && _chars < phrase.length) {
      _chars++;
      _timer = Timer(widget.typeSpeed, _tick);
    } else if (!_deleting) {
      _timer = Timer(widget.holdDuration, () {
        _deleting = true;
        _tick();
      });
    } else if (_chars > 0) {
      _chars--;
      _timer = Timer(widget.deleteSpeed, _tick);
    } else {
      _deleting = false;
      _phrase = (_phrase + 1) % widget.phrases.length;
      _timer = Timer(const Duration(milliseconds: 240), _tick);
    }

    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.textStyle ?? const TextStyle(fontSize: 16);
    final visible = widget.phrases[_phrase].substring(0, _chars);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        if (widget.prefix.isNotEmpty)
          Text(
            widget.prefix,
            style: style.copyWith(color: AppColors.textLo),
          ),
        Flexible(child: Text(visible, style: style)),
        FadeTransition(
          opacity: _blink,
          child: Container(
            margin: const EdgeInsets.only(left: 3, bottom: 1),
            width: (style.fontSize ?? 16) * 0.52,
            height: (style.fontSize ?? 16) * 1.05,
            color: widget.caretColor,
          ),
        ),
      ],
    );
  }
}
