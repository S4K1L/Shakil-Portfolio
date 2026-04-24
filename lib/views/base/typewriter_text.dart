// lib/views/base/typewriter_text.dart
// A multi-phrase typewriter that types, pauses, deletes, and types the next.

import 'dart:async';
import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final List<String> phrases;
  final TextStyle? textStyle;
  final Duration typeSpeed;
  final Duration deleteSpeed;
  final Duration holdDuration;
  final Color cursorColor;
  final String prefix;

  const TypewriterText({
    super.key,
    required this.phrases,
    this.textStyle,
    this.typeSpeed = const Duration(milliseconds: 70),
    this.deleteSpeed = const Duration(milliseconds: 36),
    this.holdDuration = const Duration(milliseconds: 1200),
    this.cursorColor = const Color(0xFF00FF88),
    this.prefix = "",
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  int _phraseIndex = 0;
  int _charCount = 0;
  bool _deleting = false;
  Timer? _timer;
  late AnimationController _blink;

  @override
  void initState() {
    super.initState();
    _blink = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    )..repeat(reverse: true);
    _tick();
  }

  void _tick() {
    final phrase = widget.phrases[_phraseIndex];
    if (!_deleting && _charCount < phrase.length) {
      _charCount++;
      _timer = Timer(widget.typeSpeed, _tick);
    } else if (!_deleting && _charCount == phrase.length) {
      _timer = Timer(widget.holdDuration, () {
        _deleting = true;
        _tick();
      });
    } else if (_deleting && _charCount > 0) {
      _charCount--;
      _timer = Timer(widget.deleteSpeed, _tick);
    } else {
      _deleting = false;
      _phraseIndex = (_phraseIndex + 1) % widget.phrases.length;
      _timer = Timer(const Duration(milliseconds: 260), _tick);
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
    final phrase = widget.phrases[_phraseIndex];
    final visible = phrase.substring(0, _charCount);
    final style = widget.textStyle ??
        const TextStyle(
          fontSize: 22,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        if (widget.prefix.isNotEmpty)
          Text(widget.prefix,
              style: style.copyWith(color: Colors.white54)),
        Flexible(
          child: Text(
            visible,
            style: style.copyWith(color: widget.cursorColor),
          ),
        ),
        FadeTransition(
          opacity: _blink,
          child: Container(
            margin: const EdgeInsets.only(left: 2, bottom: 2),
            width: 10,
            height: (style.fontSize ?? 22) + 2,
            color: widget.cursorColor,
          ),
        ),
      ],
    );
  }
}
