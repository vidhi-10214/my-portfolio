import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/animated_counter_text.dart';
import '../widgets/glass_card.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// "Foundation" — two degree cards side by side.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final columns = context.responsive.at(Breakpoints.tablet) ? 1 : 2;

    return SectionShell(
      background: palette.educationBg,
      bordered: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'EDUCATION',
            title: PortfolioData.educationTitle,
          ),
          RevealOnScroll(
            child: ResponsiveGrid(
              columns: columns,
              spacing: 24,
              children: [
                for (final entry in PortfolioData.education)
                  _EducationCard(entry),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard(this.education);

  final Education education;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GlassCard(
      hoverBorder: false,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            education.degree,
            style:
                AppTextStyles.eduDegree.copyWith(color: palette.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            education.school,
            style: AppTextStyles.eduSchool.copyWith(color: palette.accent),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: palette.border)),
            ),
            child: Wrap(
              spacing: 20,
              runSpacing: 12,
              children: [
                for (final meta in education.meta) _MetaBlock(meta),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaBlock extends StatelessWidget {
  const _MetaBlock(this.meta);

  final EducationMeta meta;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final style = (meta.isDate
            ? AppTextStyles.eduMetaDate
            : AppTextStyles.eduMetaNum)
        .copyWith(color: palette.primary);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Date ranges are labels, not quantities — only scores count up.
        if (meta.isDate)
          Text(meta.value, style: style)
        else
          AnimatedCounterText(meta.value, style: style),
        const SizedBox(height: 2),
        Text(
          meta.label,
          style:
              AppTextStyles.eduMetaLabel.copyWith(color: palette.textSecondary),
        ),
      ],
    );
  }
}
