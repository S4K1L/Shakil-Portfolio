// lib/views/base/terminal_window.dart
// IDE-style terminal window with typing boot sequence.
// Used in the hero section to make the portfolio feel like Shakil's own OS.

import 'dart:async';
import 'package:flutter/material.dart';

class TerminalLine {
  final String prompt;
  final String text;
  final Color color;
  final bool delayBeforeType;
  const TerminalLine({
    this.prompt = "",
    required this.text,
    this.color = Colors.white,
    this.delayBeforeType = false,
  });
}

class TerminalWindow extends StatefulWidget {
  final String title;
  final List<TerminalLine> lines;
  final double width;
  final Duration charSpeed;

  const TerminalWindow({
    super.key,
    this.title = "shakil@portfolio: ~/hello",
    required this.lines,
    this.width = 560,
    this.charSpeed = const Duration(milliseconds: 22),
  });

  @override
  State<TerminalWindow> createState() => _TerminalWindowState();
}

class _TerminalWindowState extends State<TerminalWindow>
    with SingleTickerProviderStateMixin {
  int _lineIndex = 0;
  int _charIndex = 0;
  Timer? _typingTimer;
  late AnimationController _cursorBlink;

  @override
  void initState() {
    super.initState();
    _cursorBlink = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    )..repeat(reverse: true);
    _tick();
  }

  void _tick() {
    if (_lineIndex >= widget.lines.length) return;
    final line = widget.lines[_lineIndex];
    if (_charIndex < line.text.length) {
      _charIndex++;
      _typingTimer = Timer(widget.charSpeed, _tick);
    } else {
      _lineIndex++;
      _charIndex = 0;
      final next = _lineIndex < widget.lines.length
          ? widget.lines[_lineIndex]
          : null;
      final delay = next?.delayBeforeType == true
          ? const Duration(milliseconds: 420)
          : const Duration(milliseconds: 160);
      _typingTimer = Timer(delay, _tick);
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _cursorBlink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color borderColor = Color(0x4400FF88);
    const Color bgTop = Color(0xFF0A0F0D);
    const Color bgBody = Color(0xCC05090A);

    return Container(
      width: widget.width,
      decoration: BoxDecoration(
        color: bgBody,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FF88).withValues(alpha: 0.15),
            blurRadius: 28,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              color: bgTop,
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              border: Border(bottom: BorderSide(color: borderColor)),
            ),
            child: Row(
              children: [
                _dot(const Color(0xFFFF5F56)),
                const SizedBox(width: 6),
                _dot(const Color(0xFFFFBD2E)),
                const SizedBox(width: 6),
                _dot(const Color(0xFF27C93F)),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontFamily: "monospace",
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.terminal,
                    color: Color(0xFF00FF88), size: 16),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < widget.lines.length; i++)
                  _buildLine(widget.lines[i], i),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLine(TerminalLine line, int i) {
    String visible;
    if (i < _lineIndex) {
      visible = line.text;
    } else if (i == _lineIndex) {
      visible = line.text.substring(0, _charIndex);
    } else {
      return const SizedBox.shrink();
    }
    final isActive = i == _lineIndex;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: DefaultTextStyle(
        style: const TextStyle(
          fontFamily: "monospace",
          fontSize: 13.5,
          height: 1.5,
          color: Colors.white70,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (line.prompt.isNotEmpty)
              Text(line.prompt,
                  style: const TextStyle(
                    color: Color(0xFF00FF88),
                    fontFamily: "monospace",
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                  )),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: visible,
                      style: TextStyle(color: line.color, height: 1.5),
                    ),
                    if (isActive)
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: FadeTransition(
                          opacity: _cursorBlink,
                          child: Container(
                            margin: const EdgeInsets.only(left: 2),
                            width: 8,
                            height: 14,
                            color: const Color(0xFF00FF88),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color c) =>
      Container(width: 10, height: 10, decoration: BoxDecoration(color: c, shape: BoxShape.circle));
}
