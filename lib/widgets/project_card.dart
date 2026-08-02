import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_launcher.dart';
import '../models/project.dart';
import '../widgets/animated_counter_text.dart';
import '../widgets/app_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/skill_chip.dart';

/// `.project-card` — a featured project: header, tags, three detail columns,
/// impact numbers, and store links.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project, this.footer});

  final Project project;

  /// Rendered inside the card below the store links. The original's markup
  /// nests the "View all 7 projects" button inside the final card this way.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;
    final narrow = responsive.at(Breakpoints.tablet);

    return GlassCard(
      radius: AppDimens.largeCardRadius,
      hoverShadow: true,
      padding: EdgeInsets.all(narrow ? 28 : 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProjectHeader(project: project, narrow: narrow),
          const SizedBox(height: 18),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [for (final tag in project.tags) SkillChip(tag)],
          ),
          const SizedBox(height: 26),
          _DetailColumns(details: project.details, narrow: narrow),
          if (project.impact.isNotEmpty) ...[
            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 24),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: palette.border)),
              ),
              child: Wrap(
                spacing: 32,
                runSpacing: 16,
                children: [
                  for (final stat in project.impact) _ImpactStat(stat),
                ],
              ),
            ),
          ],
          if (project.links.isNotEmpty) ...[
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: palette.border)),
              ),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final link in project.links)
                    StoreButton(
                      label: link.label,
                      icon: link.icon,
                      onPressed: link.isEnabled
                          ? () => LinkLauncher.open(link.url!)
                          : null,
                    ),
                ],
              ),
            ),
          ],
          if (footer != null) ...[
            const SizedBox(height: 48),
            footer!,
          ],
        ],
      ),
    );
  }
}

class _ProjectHeader extends StatelessWidget {
  const _ProjectHeader({required this.project, required this.narrow});

  final Project project;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          project.name,
          style: AppTextStyles.projectName.copyWith(color: palette.primary),
        ),
        const SizedBox(height: 4),
        Text(
          project.tagline,
          style: AppTextStyles.projectTagline
              .copyWith(color: palette.textSecondary),
        ),
      ],
    );

    final pill =
        StatusPill(label: project.statusLabel, status: project.status);

    if (narrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [pill, const SizedBox(height: 12), title],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: title),
        const SizedBox(width: 24),
        pill,
      ],
    );
  }
}

class _DetailColumns extends StatelessWidget {
  const _DetailColumns({required this.details, required this.narrow});

  final List<ProjectDetail> details;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final columns = [
      for (final detail in details)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              detail.label.toUpperCase(),
              style:
                  AppTextStyles.projectColLabel.copyWith(color: palette.accent),
            ),
            const SizedBox(height: 8),
            Text(
              detail.text,
              style: AppTextStyles.projectColText
                  .copyWith(color: palette.textSecondary),
            ),
          ],
        ),
    ];

    if (narrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < columns.length; i++) ...[
            if (i > 0) const SizedBox(height: 20),
            columns[i],
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < columns.length; i++) ...[
          if (i > 0) const SizedBox(width: 28),
          Expanded(child: columns[i]),
        ],
      ],
    );
  }
}

class _ImpactStat extends StatelessWidget {
  const _ImpactStat(this.stat);

  final ImpactStat stat;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedCounterText(
          stat.value,
          style: AppTextStyles.impactNum.copyWith(color: palette.success),
        ),
        const SizedBox(height: 2),
        Text(
          stat.label,
          style:
              AppTextStyles.impactLabel.copyWith(color: palette.textSecondary),
        ),
      ],
    );
  }
}
