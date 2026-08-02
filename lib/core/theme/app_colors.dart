import 'package:flutter/material.dart';

/// Every colour the portfolio uses, mirroring the CSS custom properties on
/// `:root` (dark) and `html[data-theme="light"]` from the original site.
///
/// Widgets read these through [AppPalette] on the active [ThemeData] rather
/// than referencing the constants directly, so a theme switch repaints
/// everything without any widget knowing which mode is active.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.primary,
    required this.accent,
    required this.accent2,
    required this.accentSoft,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.cardBg,
    required this.shadowColor,
    required this.navBg,
    required this.glow1,
    required this.glow2,
    required this.codeBg,
    required this.btnPrimaryBg,
    required this.btnPrimaryBgHover,
    required this.btnPrimaryText,
    required this.btnSecondaryHoverBorder,
    required this.statusLiveBg,
    required this.statusLiveFg,
    required this.statusTestflightBg,
    required this.statusTestflightFg,
    required this.snapshotBg,
    required this.projectsBg,
    required this.educationBg,
    required this.contactGradient,
    required this.aiOnDark,
    required this.aiTitle,
    required this.aiDesc,
    required this.aiEyebrow,
    required this.aiFeatureDivider,
    required this.aiFeatureIconBg,
    required this.aiFeatureIconFg,
    required this.pipelineBoxBg,
    required this.pipelineBoxBorder,
    required this.pipelineNodeBg,
    required this.pipelineNodeBorder,
    required this.pipelineNodeText,
    required this.pipelineLabel,
  });

  final Color primary;
  final Color accent;
  final Color accent2;
  final Color accentSoft;
  final Color bg;
  final Color surface;
  final Color surface2;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color cardBg;

  /// Base colour for elevation shadows — `--shadow-color` in the CSS.
  final Color shadowColor;
  final Color navBg;
  final Color glow1;
  final Color glow2;
  final Color codeBg;
  final Color btnPrimaryBg;
  final Color btnPrimaryBgHover;
  final Color btnPrimaryText;
  final Color btnSecondaryHoverBorder;

  final Color statusLiveBg;
  final Color statusLiveFg;
  final Color statusTestflightBg;
  final Color statusTestflightFg;

  /// Per-section background tints — the light theme gives several sections
  /// their own wash, the dark theme reuses `surface`.
  final Color snapshotBg;
  final Color projectsBg;
  final Color educationBg;

  /// Contact card fill: flat `--code-bg` in dark, an indigo gradient in light.
  final List<Color> contactGradient;

  /// The AI section paints on a near-black panel in dark mode but inverts to
  /// the page background in light mode, so it needs its own text ramp.
  final Color aiOnDark;
  final Color aiTitle;
  final Color aiDesc;
  final Color aiEyebrow;
  final Color aiFeatureDivider;
  final Color aiFeatureIconBg;
  final Color aiFeatureIconFg;
  final Color pipelineBoxBg;
  final Color pipelineBoxBorder;
  final Color pipelineNodeBg;
  final Color pipelineNodeBorder;
  final Color pipelineNodeText;
  final Color pipelineLabel;

  static const AppPalette dark = AppPalette(
    primary: Color(0xFFF3F4F6),
    accent: Color(0xFF818CF8),
    accent2: Color(0xFFA5B4FC),
    accentSoft: Color(0x24818CF8), // rgba(129,140,248,0.14)
    bg: Color(0xFF0B0E14),
    surface: Color(0xFF11151F),
    surface2: Color(0xFF161B27),
    textPrimary: Color(0xFFF3F4F6),
    textSecondary: Color(0xFF8B93A7),
    border: Color(0xFF222836),
    success: Color(0xFF34D399),
    cardBg: Color(0xFF11151F),
    shadowColor: Color(0xFF000000),
    navBg: Color(0xB80B0E14), // rgba(11,14,20,0.72)
    glow1: Color(0x24818CF8), // rgba(129,140,248,0.14)
    glow2: Color(0x12818CF8), // rgba(129,140,248,0.07)
    codeBg: Color(0xFF070910),
    btnPrimaryBg: Color(0xFF818CF8),
    btnPrimaryBgHover: Color(0xFFA5B4FC),
    btnPrimaryText: Color(0xFF0B0E14),
    btnSecondaryHoverBorder: Color(0xFFCBD1DB),
    statusLiveBg: Color(0xFFECFDF5),
    statusLiveFg: Color(0xFF059669),
    statusTestflightBg: Color(0xFFEEF0FF),
    statusTestflightFg: Color(0xFF4F46E5),
    snapshotBg: Color(0xFF11151F),
    projectsBg: Color(0xFF11151F),
    educationBg: Color(0xFF11151F),
    contactGradient: [Color(0xFF070910), Color(0xFF070910)],
    aiOnDark: Color(0xFFFFFFFF),
    aiTitle: Color(0xFFFFFFFF),
    aiDesc: Color(0xFF9CA3AF),
    aiEyebrow: Color(0xFFA5B4FC),
    aiFeatureDivider: Color(0x14FFFFFF), // rgba(255,255,255,0.08)
    aiFeatureIconBg: Color(0x2E6366F1), // rgba(99,102,241,0.18)
    aiFeatureIconFg: Color(0xFFA5B4FC),
    pipelineBoxBg: Color(0x0AFFFFFF), // rgba(255,255,255,0.04)
    pipelineBoxBorder: Color(0x1AFFFFFF), // rgba(255,255,255,0.10)
    pipelineNodeBg: Color(0x0FFFFFFF), // rgba(255,255,255,0.06)
    pipelineNodeBorder: Color(0x1AFFFFFF),
    pipelineNodeText: Color(0xFFE5E7EB),
    pipelineLabel: Color(0xFF9CA3AF),
  );

  static const AppPalette light = AppPalette(
    primary: Color(0xFF111827),
    accent: Color(0xFF6366F1),
    accent2: Color(0xFF818CF8),
    accentSoft: Color(0xFFEEF0FF),
    bg: Color(0xFFFFFFFF),
    surface: Color(0xFFF9FAFB),
    surface2: Color(0xFFF3F4F6),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF6B7280),
    border: Color(0xFFE5E7EB),
    success: Color(0xFF10B981),
    cardBg: Color(0xFFFFFFFF),
    shadowColor: Color(0xFF111827),
    navBg: Color(0xC7FFFFFF), // rgba(255,255,255,0.78)
    glow1: Color(0x126366F1), // rgba(99,102,241,0.07)
    glow2: Color(0x0A6366F1), // rgba(99,102,241,0.04)
    codeBg: Color(0xFF111827),
    btnPrimaryBg: Color(0xFF111827),
    btnPrimaryBgHover: Color(0xFF1F2937),
    btnPrimaryText: Color(0xFFFFFFFF),
    btnSecondaryHoverBorder: Color(0xFFCBD1DB),
    statusLiveBg: Color(0xFFECFDF5),
    statusLiveFg: Color(0xFF059669),
    statusTestflightBg: Color(0xFFEEF0FF),
    statusTestflightFg: Color(0xFF4F46E5),
    snapshotBg: Color(0xFFF0F1FF),
    projectsBg: Color(0xFFF5F3FF),
    educationBg: Color(0xFFF0F1FF),
    contactGradient: [
      Color(0xFF312E81),
      Color(0xFF4338CA),
      Color(0xFF6366F1),
    ],
    aiOnDark: Color(0xFF111827),
    aiTitle: Color(0xFF111827),
    aiDesc: Color(0xFF4B5563),
    aiEyebrow: Color(0xFF4338CA),
    aiFeatureDivider: Color(0x1F6366F1), // rgba(99,102,241,0.12)
    aiFeatureIconBg: Color(0x1A6366F1), // rgba(99,102,241,0.10)
    aiFeatureIconFg: Color(0xFF4338CA),
    pipelineBoxBg: Color(0x0D6366F1), // rgba(99,102,241,0.05)
    pipelineBoxBorder: Color(0x2E6366F1), // rgba(99,102,241,0.18)
    pipelineNodeBg: Color(0x126366F1), // rgba(99,102,241,0.07)
    pipelineNodeBorder: Color(0x2E6366F1),
    pipelineNodeText: Color(0xFF1E1B4B),
    pipelineLabel: Color(0xFF4338CA),
  );

  /// `rgba(var(--shadow-color), opacity)` from the CSS.
  Color shadow(double opacity) => shadowColor.withValues(alpha: opacity);

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    // The site cross-fades whole surfaces rather than individual tokens, so
    // snapping at the midpoint keeps the transition crisp and cheap.
    if (other is! AppPalette) return this;
    return t < 0.5 ? this : other;
  }
}
