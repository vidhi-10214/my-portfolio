import 'package:flutter/material.dart';

import '../core/theme/theme_controller.dart';
import '../core/utils/section_navigator.dart';
import '../core/utils/url_fragment_io.dart'
    if (dart.library.js_interop) '../core/utils/url_fragment_web.dart';
import '../screens/home_screen.dart';

/// The site is one page with `#anchor` targets, so routing is just resolving a
/// fragment to a [SectionId] and handing it to [HomeScreen] to scroll to.
///
/// Doing it here rather than with a router package keeps `/#projects` working
/// on web while native builds simply open at the top.
abstract final class AppRoutes {
  static const Map<String, SectionId> anchors = {
    'projects': SectionId.projects,
    'ai': SectionId.ai,
    'experience': SectionId.experience,
    'stack': SectionId.stack,
    'contact': SectionId.contact,
  };

  /// Resolves the launch target from the URL fragment, falling back to the
  /// engine's route name for platforms that supply one.
  static SectionId? initialSection() {
    final fragment = readUrlFragment() ??
        WidgetsBinding.instance.platformDispatcher.defaultRouteName;
    final name = fragment.replaceAll(RegExp(r'^[/#]+'), '');
    return anchors[name];
  }
}

class AppRouter extends StatelessWidget {
  const AppRouter({
    super.key,
    required this.themeController,
    this.initialSection,
  });

  final ThemeController themeController;
  final SectionId? initialSection;

  @override
  Widget build(BuildContext context) {
    return HomeScreen(
      themeController: themeController,
      initialSection: initialSection ?? AppRoutes.initialSection(),
    );
  }
}
