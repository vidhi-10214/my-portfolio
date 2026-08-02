import 'package:flutter/material.dart';

import '../core/constants/app_assets.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import '../core/utils/section_navigator.dart';
import '../sections/about_section.dart';
import '../sections/achievements_section.dart';
import '../sections/ai_section.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/engineering_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/nav_bar.dart';
import '../sections/projects_section.dart';
import '../sections/snapshot_section.dart';
import '../sections/stack_section.dart';
import '../widgets/scroll_chrome.dart';

/// The single scrolling page. Sections are laid out in the same order as the
/// source document, with the navbar and progress bar floating above them.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.themeController,
    this.initialSection,
  });

  final ThemeController themeController;

  /// Deep-link target from the URL fragment, e.g. `/#projects`.
  final SectionId? initialSection;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final SectionNavigator _navigator = SectionNavigator();

  @override
  void initState() {
    super.initState();
    _navigator.attach();

    final target = widget.initialSection;
    if (target != null && target != SectionId.hero) {
      // Two frames: the first lays the page out, the second gives the sections
      // measurable offsets to scroll to.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _navigator.scrollTo(target, animate: false);
        });
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Decode the hero portrait up front so it is ready for the first paint
    // instead of popping in after the entrance animation has finished.
    precacheImage(const AssetImage(AppAssets.profilePhoto), context);
  }

  @override
  void dispose() {
    _navigator.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: palette.bg,
      endDrawer: NavDrawer(navigator: _navigator),
      body: CursorGlow(
        child: Stack(
          children: [
            Positioned.fill(
              child: SelectionArea(
                child: SingleChildScrollView(
                  controller: _navigator.scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.hero),
                        child: HeroSection(navigator: _navigator),
                      ),
                      const SnapshotSection(),
                      const AboutSection(),
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.projects),
                        child: const ProjectsSection(),
                      ),
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.ai),
                        child: const AiSection(),
                      ),
                      const EngineeringSection(),
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.experience),
                        child: const ExperienceSection(),
                      ),
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.stack),
                        child: const StackSection(),
                      ),
                      AchievementsSection(navigator: _navigator),
                      const EducationSection(),
                      KeyedSubtree(
                        key: _navigator.keyFor(SectionId.contact),
                        child: const ContactSection(),
                      ),
                      const FooterSection(),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: PortfolioNavBar(
                navigator: _navigator,
                themeController: widget.themeController,
                onOpenMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ScrollProgressBar(navigator: _navigator),
            ),
          ],
        ),
      ),
    );
  }
}
