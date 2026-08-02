import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/animated_counter_text.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/glass_card.dart';
import '../widgets/hover_builder.dart';
import '../widgets/layout.dart';
import '../widgets/magnetic_hover.dart';
import '../widgets/reveal_on_scroll.dart';

/// `.snapshot` — the five-cell metric strip. The cells sit on a border-coloured
/// backdrop with 1px gaps, which is what produces the hairline grid.
class SnapshotSection extends StatelessWidget {
  const SnapshotSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;

    final columns = responsive.pick(
      base: 5,
      below: {Breakpoints.sm: 1, Breakpoints.laptop: 2},
    );

    return SectionShell(
      background: palette.snapshotBg,
      bordered: true,
      verticalPadding: AppDimens.sectionPaddingSmall,
      child: RevealOnScroll(
        child: Container(
          decoration: BoxDecoration(
            color: palette.border,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: palette.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: _MetricGrid(columns: columns),
        ),
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    final metrics = PortfolioData.metrics;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellWidth =
            (constraints.maxWidth - (columns - 1)) / columns;

        final rows = <Widget>[];
        for (var start = 0; start < metrics.length; start += columns) {
          final slice = metrics.sublist(
            start,
            (start + columns).clamp(0, metrics.length),
          );
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < slice.length; i++) ...[
                    if (i > 0) const SizedBox(width: 1),
                    SizedBox(
                      width: cellWidth,
                      child: MagneticHover(child: _MetricCard(slice[i])),
                    ),
                  ],
                  // A partial final row keeps the grid backdrop visible in the
                  // empty cells, exactly as the CSS grid gap does.
                  if (slice.length < columns)
                    SizedBox(
                      width: (cellWidth + 1) * (columns - slice.length),
                      child: ColoredBox(
                        color: context.palette.cardBg,
                        child: const SizedBox.expand(),
                      ),
                    ),
                ],
              ),
            ),
          );
        }

        return Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: 1),
              rows[i],
            ],
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard(this.metric);

  final Metric metric;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) => AnimatedContainer(
        duration: AppDurations.medium,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
        color: hovered ? palette.accentSoft : palette.cardBg,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBadge(
              size: 32,
              radius: 8,
              hovered: hovered,
              child: AppSvgIcon(
                metric.icon,
                size: 18,
                color: hovered ? Colors.white : palette.accent,
              ),
            ),
            const SizedBox(height: 10),
            AnimatedCounterText(
              metric.value,
              style: AppTextStyles.metricNum.copyWith(color: palette.primary),
            ),
            const SizedBox(height: 10),
            Text(
              metric.label,
              style: AppTextStyles.metricLabel
                  .copyWith(color: palette.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
