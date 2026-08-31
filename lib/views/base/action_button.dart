import 'package:flutter/material.dart';

import '../../utils/theme/theme.dart';
import '../../utils/theme/tokens.dart';
import '../../utils/theme/typography.dart';

enum ActionVariant {
  /// The one primary action on a page. Carries the brand gradient — this is
  /// the only place in the system besides the active nav pill that does.
  primary,

  /// Default action. Hairline border, accent on hover.
  ghost,

  /// Compact action for inside cards and toolbars.
  quiet,
}

/// The single button in the system.
///
/// Replaces `_CtaButton`, `_ConnectBtn`, `_DialogBtn` and `_IconBtn`, which
/// were four separate `StatefulWidget`s with duplicated hover logic and
/// subtly different padding, radii and hover colours.
class ActionButton extends StatefulWidget {
  const ActionButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.variant = ActionVariant.ghost,
    this.accent = AppColors.accent,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final ActionVariant variant;

  /// Hover tint for [ActionVariant.ghost] and [ActionVariant.quiet].
  final Color accent;

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  bool _hover = false;

  bool get _isPrimary => widget.variant == ActionVariant.primary;
  bool get _isQuiet => widget.variant == ActionVariant.quiet;

  @override
  Widget build(BuildContext context) {
    final fg = _isPrimary
        ? AppColors.background
        : _hover
            ? widget.accent
            : AppColors.textMid;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          curve: Motion.out,
          transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
          padding: EdgeInsets.symmetric(
            horizontal: _isQuiet ? Space.md : Space.lg + 2,
            vertical: _isQuiet ? 7 : 11,
          ),
          decoration: BoxDecoration(
            gradient: _isPrimary ? Grads.brand : null,
            color: _isPrimary
                ? null
                : _hover
                    ? widget.accent.withValues(alpha: 0.10)
                    : AppColors.card,
            borderRadius: Radii.controlAll,
            border: Border.all(
              color: _isPrimary
                  ? Colors.transparent
                  : _hover
                      ? widget.accent.withValues(alpha: 0.5)
                      : AppColors.line,
              width: Lines.hair,
            ),
            boxShadow: _isPrimary && _hover
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.45),
                      blurRadius: 24,
                      spreadRadius: -6,
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: _isQuiet ? 13 : 15, color: fg),
                SizedBox(width: _isQuiet ? Space.xs + 2 : Space.sm),
              ],
              Text(
                widget.label.toUpperCase(),
                style: AppType.label(
                  size: _isQuiet ? 9.5 : 10.5,
                  color: fg,
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
