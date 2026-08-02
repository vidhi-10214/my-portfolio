import 'package:flutter/widgets.dart';

/// The exact `max-width` values the original stylesheet breaks at. Keeping the
/// raw numbers here means every grid can reuse the same thresholds instead of
/// inventing its own.
abstract final class Breakpoints {
  static const double xs = 420;
  static const double sm = 540;
  static const double smPlus = 560;
  static const double mobile = 600;
  static const double tablet = 760;
  static const double navCollapse = 860;
  static const double laptop = 900;
  static const double stackWide = 980;

  /// `--max-w` on `.wrap`.
  static const double contentMaxWidth = 1180;

  /// `.wrap { padding: 0 32px }`, tightened on phones so cards keep their
  /// internal padding on a 360px screen.
  static double gutter(double width) => width <= mobile ? 20 : 32;
}

/// Coarse device buckets for layout decisions that are about form factor
/// rather than a specific CSS breakpoint.
enum DeviceType { mobile, tablet, laptop, desktop }

/// Width-derived layout helpers. Constructed once per build from a
/// [LayoutBuilder] or [MediaQuery] so nothing re-reads sizes ad hoc.
@immutable
class Responsive {
  const Responsive(this.width);

  factory Responsive.of(BuildContext context) =>
      Responsive(MediaQuery.sizeOf(context).width);

  final double width;

  DeviceType get device {
    if (width <= Breakpoints.mobile) return DeviceType.mobile;
    if (width <= Breakpoints.navCollapse) return DeviceType.tablet;
    if (width <= Breakpoints.stackWide) return DeviceType.laptop;
    return DeviceType.desktop;
  }

  bool get isMobile => device == DeviceType.mobile;
  bool get isTablet => device == DeviceType.tablet;
  bool get isDesktop => device == DeviceType.desktop;

  /// True below `@media (max-width:860px)` — where the nav links collapse.
  bool get isNavCollapsed => width <= Breakpoints.navCollapse;

  bool at(double maxWidth) => width <= maxWidth;

  double get gutter => Breakpoints.gutter(width);

  /// Picks the first value whose breakpoint the viewport is still under,
  /// falling back to [base] on the widest screens.
  T pick<T>({
    required T base,
    Map<double, T> below = const {},
  }) {
    final entries = below.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    for (final entry in entries) {
      if (width <= entry.key) return entry.value;
    }
    return base;
  }
}

extension ResponsiveContext on BuildContext {
  Responsive get responsive => Responsive.of(this);
}
