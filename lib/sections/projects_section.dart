import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/app_button.dart';
import '../widgets/layout.dart';
import '../widgets/project_card.dart';
import '../widgets/reveal_on_scroll.dart';
import 'projects_modal.dart';

/// `#projects` — the five featured cards plus the sheet trigger.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final featured = PortfolioData.featuredProjects;

    return SectionShell(
      background: palette.projectsBg,
      bordered: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'FEATURED WORK',
            title: PortfolioData.projectsTitle,
            description: PortfolioData.projectsDesc,
          ),
          for (var i = 0; i < featured.length; i++) ...[
            if (i > 0) const SizedBox(height: 24),
            RevealOnScroll(
              child: ProjectCard(
                project: featured[i],
                // The source markup leaves the last card open, so the
                // "View all" button renders inside it.
                footer: i == featured.length - 1
                    ? Center(
                        child: SeeAllButton(
                          label:
                              'View all ${PortfolioData.projects.length} projects',
                          onPressed: () => showAllProjectsSheet(context),
                        ),
                      )
                    : null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
