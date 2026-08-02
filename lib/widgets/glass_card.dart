import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/theme/app_theme.dart';
import 'hover_builder.dart';

/// The bordered surface every card on the site shares: `--card-bg` fill,
/// `--border` hairline, and an optional accent-tinted hover state.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    this.child,
    this.padding = const EdgeInsets.all(24),
    this.radius = AppDimens.cardRadius,
    this.hoverBorder = true,
    this.hoverFill = false,
    this.hoverShadow = false,
    this.hoverGlow = false,
    this.background,
    this.onTap,
    this.builder,
  });

  /// Static content. Supply either this or [builder].
  final Widget? child;
  final EdgeInsets padding;
  final double radius;

  /// `:hover { border-color: var(--accent) }`.
  final bool hoverBorder;

  /// `:hover { background: var(--accent-soft) }`.
  final bool hoverFill;

  /// `:hover { box-shadow: 0 20px 40px -24px … }`.
  final bool hoverShadow;

  /// The achievement cards' `box-shadow: 0 0 0 1px accent, inset …` treatment.
  final bool hoverGlow;

  final Color? background;
  final VoidCallback? onTap;

  /// Lets a card react to its own hover state — used where an icon swatch
  /// inverts alongside the card.
  final Widget Function(BuildContext context, bool hovered)? builder;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      cursor: onTap == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onTap: onTap,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: AppDurations.medium,
          padding: padding,
          decoration: BoxDecoration(
            color: hovered && hoverFill
                ? palette.accentSoft
                : hovered && hoverGlow
                    ? palette.accent.withValues(alpha: 0.05)
                    : (background ?? palette.cardBg),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: hovered && hoverBorder ? palette.accent : palette.border,
            ),
            boxShadow: [
              if (hovered && hoverShadow)
                BoxShadow(
                  color: palette.shadow(0.18),
                  blurRadius: 40,
                  spreadRadius: -24,
                  offset: const Offset(0, 20),
                ),
              if (hovered && hoverGlow)
                BoxShadow(color: palette.accent, spreadRadius: 1),
            ],
          ),
          child: builder?.call(context, hovered) ?? child ?? const SizedBox(),
        );
      },
    );
  }
}

/// A rounded square holding an icon, tinted `--accent-soft` and inverting to a
/// solid accent fill when its parent card is hovered.
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.child,
    required this.size,
    this.hovered = false,
    this.radius = 9,
    this.backgroundOverride,
  });

  final Widget child;
  final double size;
  final bool hovered;
  final double radius;
  final Color? backgroundOverride;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return AnimatedContainer(
      duration: AppDurations.medium,
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: hovered
            ? palette.accent
            : (backgroundOverride ?? palette.accentSoft),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
