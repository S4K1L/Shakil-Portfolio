import 'package:flutter/material.dart';

/// Exposes the page's [ScrollController] to descendants, so reveal-on-scroll
/// widgets and the pinned process section can follow the scroll position.
class PageScope extends InheritedWidget {
  const PageScope({super.key, required this.controller, required super.child});

  final ScrollController controller;

  static ScrollController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PageScope>()?.controller;

  @override
  bool updateShouldNotify(PageScope old) => controller != old.controller;
}
