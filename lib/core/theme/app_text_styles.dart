import 'package:flutter/material.dart';

/// Font families and the type ramp lifted from the site's CSS.
///
/// Sizes are unscaled logical pixels so they match the CSS `px` values exactly;
/// responsive sizes that used `clamp()` live in [AppTextStyles.clamp].
abstract final class AppFonts {
  static const String sans = 'Inter';
  static const String mono = 'JetBrainsMono';
}

abstract final class AppTextStyles {
  /// Body line-height is `1.5` on `body`; CSS line-height is a multiplier of
  /// font-size, which maps directly onto Flutter's [TextStyle.height].
  static const double baseLineHeight = 1.5;

  static TextStyle _sans({
    required double size,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    Color? color,
  }) =>
      TextStyle(
        fontFamily: AppFonts.sans,
        fontSize: size,
        fontWeight: weight,
        height: height,
        // CSS `letter-spacing` is em-based; Flutter wants logical pixels.
        letterSpacing: letterSpacing == null ? null : letterSpacing * size,
        color: color,
      );

  static TextStyle _mono({
    required double size,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    Color? color,
  }) =>
      TextStyle(
        fontFamily: AppFonts.mono,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing == null ? null : letterSpacing * size,
        color: color,
      );

  /// The CSS `clamp(min, preferred, max)` helper — `preferred` is a viewport
  /// percentage, e.g. `clamp(34px, 4.4vw, 56px)`.
  static double clamp({
    required double min,
    required double vw,
    required double max,
    required double viewportWidth,
  }) =>
      (viewportWidth * vw / 100).clamp(min, max);

  // ── Navigation ────────────────────────────────────────────────────────────
  static TextStyle get navLogo =>
      _mono(size: 15, weight: FontWeight.w600, letterSpacing: -0.01);
  static TextStyle get navLink => _sans(size: 14, weight: FontWeight.w500);
  static TextStyle get navCta => _sans(size: 13.5, weight: FontWeight.w600);

  // ── Hero ──────────────────────────────────────────────────────────────────
  static TextStyle heroHeadline(double viewportWidth) => _sans(
        size: clamp(min: 34, vw: 4.4, max: 56, viewportWidth: viewportWidth),
        weight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -0.025,
      );
  static TextStyle get heroKicker => _mono(size: 13);
  static TextStyle get heroSub => _sans(size: 18, height: 1.6);
  static TextStyle get heroStatNum =>
      _mono(size: 26, weight: FontWeight.w700, letterSpacing: -0.02);
  static TextStyle get heroStatLabel => _sans(size: 13);
  static TextStyle get codeBody => _mono(size: 13, height: 1.85);

  // ── Section scaffolding ───────────────────────────────────────────────────
  static TextStyle get eyebrow =>
      _mono(size: 12.5, weight: FontWeight.w500, letterSpacing: 0.02);
  static TextStyle sectionTitle(double viewportWidth) => _sans(
        size: clamp(min: 28, vw: 3, max: 38, viewportWidth: viewportWidth),
        weight: FontWeight.w700,
        letterSpacing: -0.02,
      );
  static TextStyle get sectionDesc => _sans(size: 16.5, height: 1.65);

  // ── Buttons & chips ───────────────────────────────────────────────────────
  static TextStyle get button => _sans(size: 14.5, weight: FontWeight.w600);
  static TextStyle get storeButton =>
      _mono(size: 12, weight: FontWeight.w600);
  static TextStyle get storeButtonSmall =>
      _mono(size: 12.5, weight: FontWeight.w600);
  static TextStyle get seeAllButton => _sans(size: 15, weight: FontWeight.w600);
  static TextStyle get tag => _mono(size: 11.5);

  // ── Metrics ───────────────────────────────────────────────────────────────
  static TextStyle get metricNum =>
      _mono(size: 26, weight: FontWeight.w700, height: 1, letterSpacing: -0.02);
  static TextStyle get metricLabel => _sans(size: 12.5, height: 1.45);

  // ── About ─────────────────────────────────────────────────────────────────
  static TextStyle get aboutBody => _sans(size: 16.5, height: 1.8);
  static TextStyle get railYear =>
      _mono(size: 12.5, weight: FontWeight.w600);
  static TextStyle get railTitle => _sans(size: 15.5, weight: FontWeight.w600);
  static TextStyle get railSub => _sans(size: 13.5);

  // ── Projects ──────────────────────────────────────────────────────────────
  static TextStyle get projectName =>
      _sans(size: 22, weight: FontWeight.w700, letterSpacing: -0.015);
  static TextStyle get projectTagline => _sans(size: 14.5);
  static TextStyle get projectStatus =>
      _mono(size: 11.5, weight: FontWeight.w600);
  static TextStyle get projectColLabel =>
      _mono(size: 11, weight: FontWeight.w600, letterSpacing: 0.05);
  static TextStyle get projectColText => _sans(size: 14.5, height: 1.65);
  static TextStyle get impactNum => _mono(size: 21, weight: FontWeight.w700);
  static TextStyle get impactLabel => _sans(size: 12.5);

  // ── Projects modal ────────────────────────────────────────────────────────
  static TextStyle get modalTitle => _sans(size: 28, weight: FontWeight.w700);
  static TextStyle get modalProjectName =>
      _sans(size: 16, weight: FontWeight.w700);
  static TextStyle get modalProjectSub => _sans(size: 13, height: 1.4);
  static TextStyle get modalStat => _mono(size: 12, weight: FontWeight.w600);

  // ── AI section ────────────────────────────────────────────────────────────
  static TextStyle get aiFeatureTitle =>
      _sans(size: 15.5, weight: FontWeight.w600);
  static TextStyle get aiFeatureDesc => _sans(size: 13.5, height: 1.55);
  static TextStyle get pipelineLabel =>
      _mono(size: 11.5, letterSpacing: 0.04);
  static TextStyle get pipelineNode => _mono(size: 12.5);

  // ── Engineering / architecture ────────────────────────────────────────────
  static TextStyle get archTitle => _sans(size: 15, weight: FontWeight.w600);
  static TextStyle get archDesc => _sans(size: 13.5, height: 1.55);
  static TextStyle get archDiagramEyebrow =>
      _mono(size: 11, letterSpacing: 0.05);
  static TextStyle get archDiagramTitle =>
      _sans(size: 17, weight: FontWeight.w700);
  static TextStyle get archLayerLabel =>
      _mono(size: 10.5, weight: FontWeight.w700, letterSpacing: 0.06);
  static TextStyle get archLayerName =>
      _sans(size: 16, weight: FontWeight.w700);
  static TextStyle get archLayerDesc => _sans(size: 13, height: 1.55);
  static TextStyle get archLayerItem => _mono(size: 11.5);
  static TextStyle get archFlow => _mono(size: 12);

  // ── Experience timeline ───────────────────────────────────────────────────
  static TextStyle get tlRole => _sans(size: 19, weight: FontWeight.w700);
  static TextStyle get tlPeriod => _mono(size: 12.5);
  static TextStyle get tlCompany => _sans(size: 14.5, weight: FontWeight.w600);
  static TextStyle get tlPoint => _sans(size: 14.5, height: 1.65);

  // ── Stack ─────────────────────────────────────────────────────────────────
  static TextStyle get stackClusterTitle =>
      _mono(size: 12, weight: FontWeight.w600, letterSpacing: 0.04);
  static TextStyle get stackItem => _sans(size: 14, weight: FontWeight.w500);

  // ── Achievements ──────────────────────────────────────────────────────────
  static TextStyle get achTitle =>
      _sans(size: 15.5, weight: FontWeight.w600, height: 1.4);
  static TextStyle get achDesc => _sans(size: 13.5, height: 1.6);

  // ── Education ─────────────────────────────────────────────────────────────
  static TextStyle get eduDegree => _sans(size: 18, weight: FontWeight.w700);
  static TextStyle get eduSchool => _sans(size: 14.5, weight: FontWeight.w600);
  static TextStyle get eduMetaNum => _mono(size: 20, weight: FontWeight.w700);
  static TextStyle get eduMetaDate =>
      _sans(size: 20, weight: FontWeight.w700, letterSpacing: -0.01);
  static TextStyle get eduMetaLabel => _sans(size: 12.5);

  // ── Contact & footer ──────────────────────────────────────────────────────
  static TextStyle contactHeadline(double viewportWidth) => _sans(
        size: clamp(min: 30, vw: 4, max: 46, viewportWidth: viewportWidth),
        weight: FontWeight.w700,
        letterSpacing: -0.025,
      );
  static TextStyle get contactSub => _sans(size: 17);
  static TextStyle get contactLink => _sans(size: 14.5);
  static TextStyle get footerText => _mono(size: 13);
  static TextStyle get footerTextSmall => _mono(size: 12);
}
