import 'package:flutter/material.dart';

import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../models/content_models.dart';
import 'rich_paragraph.dart';

/// The body of a timeline entry: role, period, company, and bulleted points.
class ExperienceCard extends StatelessWidget {
  const ExperienceCard({
    super.key,
    required this.entry,
    this.narrow = false,
  });

  final ExperienceEntry entry;

  /// Stacks the role above the period once the row can no longer hold both.
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    final role = Text(
      entry.role,
      style: AppTextStyles.tlRole.copyWith(color: palette.primary),
    );
    final period = Text(
      entry.period,
      style: AppTextStyles.tlPeriod.copyWith(color: palette.textSecondary),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (narrow)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [role, const SizedBox(height: 4), period],
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: role),
              const SizedBox(width: 8),
              period,
            ],
          ),
        const SizedBox(height: 4),
        Text(
          entry.company,
          style: AppTextStyles.tlCompany.copyWith(color: palette.accent),
        ),
        const SizedBox(height: 18),
        for (var i = 0; i < entry.points.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == entry.points.length - 1 ? 0 : 10,
            ),
            child: _BulletPoint(entry.points[i]),
          ),
      ],
    );
  }
}

/// `.tl-points li` — a 6px accent dot aligned with the first line of text.
class _BulletPoint extends StatelessWidget {
  const _BulletPoint(this.line);

  final RichLine line;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final style = AppTextStyles.tlPoint.copyWith(color: palette.textSecondary);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // Centres the dot on the cap height of the first line.
          padding: const EdgeInsets.only(top: 9),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: palette.accent,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: RichParagraph(line, style: style)),
      ],
    );
  }
}
