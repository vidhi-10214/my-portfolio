import 'package:ankita_portfolio/core/theme/app_colors.dart';
import 'package:ankita_portfolio/core/theme/app_theme.dart';
import 'package:ankita_portfolio/core/theme/theme_controller.dart';
import 'package:ankita_portfolio/data/portfolio_data.dart';
import 'package:ankita_portfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUp(() {
    // Report visibility synchronously so no debounce timer outlives the test.
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('renders the hero and starts in dark mode', (tester) async {
    // A desktop-sized surface so the two-column hero layout is exercised.
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(PortfolioApp(themeController: ThemeController()));
    await tester.pump(const Duration(seconds: 2));

    expect(find.textContaining('Flutter engineer building'), findsOneWidget);
    expect(find.text(PortfolioData.availability), findsOneWidget);

    // Read the theme from inside the app, not from the test's ambient context.
    final context = tester.element(find.byType(Scaffold));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(context.palette.bg, AppPalette.dark.bg);
  });
}
