import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'core/constants/app_dimens.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'core/utils/section_navigator.dart';
import 'data/portfolio_data.dart';
import 'routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Reveal animations should fire as soon as an element edges into view, not
  // after the package's default 500ms debounce.
  VisibilityDetectorController.instance.updateInterval =
      const Duration(milliseconds: 50);

  // Resolve the `#anchor` before the engine's URL strategy rewrites it.
  final initialSection = AppRoutes.initialSection();

  final themeController = ThemeController();
  await themeController.load();

  runApp(
    PortfolioApp(
      themeController: themeController,
      initialSection: initialSection,
    ),
  );
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({
    super.key,
    required this.themeController,
    this.initialSection,
  });

  final ThemeController themeController;

  /// Section to open scrolled to, taken from the launch URL's fragment.
  final SectionId? initialSection;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) => MaterialApp(
        title: PortfolioData.pageTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeController.mode,
        themeAnimationDuration: AppDurations.themeSwitch,
        themeAnimationCurve: Curves.easeInOut,
        scrollBehavior: const _PortfolioScrollBehavior(),
        home: AppRouter(
          themeController: themeController,
          initialSection: initialSection,
        ),
      ),
    );
  }
}

/// Lets the page be dragged with a mouse or trackpad the way a web page can,
/// and drops the overscroll glow — the site has none.
class _PortfolioScrollBehavior extends MaterialScrollBehavior {
  const _PortfolioScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => PointerDeviceKind.values.toSet();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) =>
      child;
}
