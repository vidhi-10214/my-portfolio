import 'package:flutter/animation.dart';

/// Spacing, radii and animation timings taken from the stylesheet, so the
/// numbers live in one place instead of being sprinkled through widgets.
abstract final class AppDimens {
  static const double navHeight = 68;
  static const double radius = 12;
  static const double cardRadius = 14;
  static const double largeCardRadius = 16;
  static const double panelRadius = 18;
  static const double sectionRadius = 24;
  static const double buttonRadius = 9;

  /// `.section-pad` / `.section-pad-sm`.
  static const double sectionPadding = 108;
  static const double sectionPaddingSmall = 80;

  /// `.section-head { margin-bottom: 56px }`.
  static const double sectionHeadGap = 56;
  static const double sectionHeadMaxWidth = 640;
}

abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration reveal = Duration(milliseconds: 700);
  static const Duration heroEntrance = Duration(milliseconds: 750);
  static const Duration themeSwitch = Duration(milliseconds: 350);
  static const Duration countUp = Duration(milliseconds: 1400);
  static const Duration modal = Duration(milliseconds: 400);
  static const Duration scrollTo = Duration(milliseconds: 700);
}

abstract final class AppCurves {
  /// `cubic-bezier(.16, 1, .3, 1)` — the site's signature ease-out.
  static const Cubic easeOutExpo = Cubic(0.16, 1, 0.3, 1);
}
