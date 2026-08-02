import 'package:flutter/material.dart';

import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../models/project.dart';

/// `.tag` — the small mono chip listing a technology.
class SkillChip extends StatelessWidget {
  const SkillChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: palette.border),
      ),
      child: Text(
        label,
        style: AppTextStyles.tag.copyWith(color: palette.textSecondary),
      ),
    );
  }
}

/// `.project-status` — the rounded pill next to a project name.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.status});

  final String label;
  final ProjectStatus status;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final (background, foreground, border) = switch (status) {
      ProjectStatus.live => (
          palette.statusLiveBg,
          palette.statusLiveFg,
          null,
        ),
      ProjectStatus.testflight => (
          palette.statusTestflightBg,
          palette.statusTestflightFg,
          null,
        ),
      ProjectStatus.region => (
          palette.surface,
          palette.textSecondary,
          null,
        ),
      ProjectStatus.delivered => (
          palette.accent.withValues(alpha: 0.1),
          palette.accent2,
          palette.accent.withValues(alpha: 0.25),
        ),
      // Research work is neither shipped nor client-delivered, so it reads as
      // a quiet outline rather than borrowing either pill's fill.
      ProjectStatus.research => (
          palette.surface,
          palette.textSecondary,
          palette.border,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        border: border == null ? null : Border.all(color: border),
      ),
      child: Text(
        label,
        style: AppTextStyles.projectStatus.copyWith(color: foreground),
      ),
    );
  }
}
