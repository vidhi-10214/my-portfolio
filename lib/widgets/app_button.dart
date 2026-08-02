import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/constants/app_icons.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import 'app_svg_icon.dart';
import 'hover_builder.dart';

/// The three `.btn` variants from the stylesheet.
enum AppButtonVariant {
  /// `.btn-primary` — solid, inverse text, lifts and shadows on hover.
  primary,

  /// `.btn-secondary` — card fill with a border that brightens on hover.
  secondary,

  /// `.btn-accent` — indigo fill on white text, used inside the contact card.
  accent,
}

/// A `.btn` — 13/24 padding, 9px radius, a −2px hover lift, and an optional
/// trailing arrow that slides 3px right with the hover.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.showArrow = false,
    this.backgroundOverride,
    this.foregroundOverride,
    this.borderOverride,
  });

  final String label;
  final VoidCallback onPressed;
  final AppButtonVariant variant;
  final bool showArrow;

  /// Used by the contact card's translucent "Download résumé" button, which
  /// overrides `.btn-secondary` inline.
  final Color? backgroundOverride;
  final Color? foregroundOverride;
  final Color? borderOverride;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      onTap: onPressed,
      builder: (context, hovered) {
        final (background, foreground, border, shadow) = switch (variant) {
          AppButtonVariant.primary => (
              hovered ? palette.btnPrimaryBgHover : palette.btnPrimaryBg,
              palette.btnPrimaryText,
              null,
              hovered ? palette.shadow(0.4) : null,
            ),
          AppButtonVariant.secondary => (
              backgroundOverride ?? palette.cardBg,
              foregroundOverride ?? palette.textPrimary,
              hovered
                  ? (borderOverride == null
                      ? palette.btnSecondaryHoverBorder
                      : borderOverride!.withValues(alpha: 0.5))
                  : (borderOverride ?? palette.border),
              null,
            ),
          AppButtonVariant.accent => (
              hovered ? const Color(0xFF4F46E5) : palette.accent,
              Colors.white,
              null,
              hovered ? const Color(0xFF6366F1).withValues(alpha: 0.5) : null,
            ),
        };

        return AnimatedContainer(
          duration: AppDurations.fast,
          curve: AppCurves.easeOutExpo,
          transform: Matrix4.translationValues(0, hovered ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppDimens.buttonRadius),
            border: border == null ? null : Border.all(color: border),
            boxShadow: shadow == null
                ? null
                : [
                    BoxShadow(
                      color: shadow,
                      blurRadius: 20,
                      spreadRadius: -8,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTextStyles.button.copyWith(color: foreground)),
              if (showArrow) ...[
                const SizedBox(width: 8),
                AnimatedSlide(
                  offset: Offset(hovered ? 0.2 : 0, 0),
                  duration: AppDurations.medium,
                  curve: AppCurves.easeOutExpo,
                  child: Text(
                    '→',
                    style:
                        AppTextStyles.button.copyWith(color: foreground),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// `.store-btn` — a mono-type pill linking to an app store. Muted, disabled
/// variants (client-only builds) drop the hover treatment entirely.
class StoreButton extends StatelessWidget {
  const StoreButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.compact = false,
    this.showIcon = true,
  });

  final String label;
  final String icon;
  final VoidCallback? onPressed;

  /// `.store-btn-sm`, used inside the all-projects sheet.
  final bool compact;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final enabled = onPressed != null;

    return HoverBuilder(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onTap: onPressed,
      builder: (context, hoveredRaw) {
        final hovered = hoveredRaw && enabled;
        final foreground = enabled
            ? (hovered ? palette.accent : palette.textPrimary)
            : palette.textSecondary;

        return AnimatedContainer(
          duration: AppDurations.fast,
          transform: Matrix4.translationValues(0, hovered ? -1 : 0, 0),
          padding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: compact ? 7 : 8,
          ),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hovered ? palette.accent : palette.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showIcon) ...[
                AppSvgIcon(icon, size: 14, color: foreground),
                const SizedBox(width: 7),
              ],
              // The longest labels ("Available for Singapore Audience Only")
              // are wider than a phone-width card, so the pill wraps its text
              // rather than letting it run past the edge.
              Flexible(
                child: Text(
                  label,
                  style: (compact
                          ? AppTextStyles.storeButtonSmall
                          : AppTextStyles.storeButton)
                      .copyWith(color: foreground),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// `.see-all-btn` — the pill that opens the all-projects sheet. Its inner gap
/// widens from 10 to 14px on hover, which is reproduced here.
class SeeAllButton extends StatelessWidget {
  const SeeAllButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    // On a 320px screen the pill's own padding is what pushes the label past
    // the card edge, so it tightens rather than the type shrinking.
    final narrow = context.responsive.isMobile;

    return HoverBuilder(
      onTap: onPressed,
      builder: (context, hovered) {
        final foreground = hovered ? Colors.white : palette.accent;
        return AnimatedContainer(
          duration: AppDurations.medium,
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: narrow ? 18 : 28,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: hovered ? palette.accent : palette.accentSoft,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: hovered
                  ? palette.accent
                  : palette.accent.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: AppTextStyles.seeAllButton.copyWith(color: foreground),
                ),
              ),
              AnimatedContainer(
                duration: AppDurations.medium,
                width: hovered ? 14 : 10,
              ),
              AppSvgIcon(AppIcons.arrowRight, size: 18, color: foreground),
            ],
          ),
        );
      },
    );
  }
}
