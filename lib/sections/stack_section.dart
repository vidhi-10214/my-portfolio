import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/glass_card.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// `#stack` — five curated clusters of tools.
class StackSection extends StatelessWidget {
  const StackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;

    final columns = responsive.pick(
      base: 5,
      below: {Breakpoints.mobile: 2, Breakpoints.stackWide: 3},
    );

    return SectionShell(
      background: palette.surface,
      bordered: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'TECH STACK',
            title: PortfolioData.stackTitle,
            description: PortfolioData.stackDesc,
          ),
          ResponsiveGrid(
            columns: columns,
            spacing: 18,
            children: [
              for (var i = 0; i < PortfolioData.stack.length; i++)
                RevealOnScroll.staggered(
                  index: i,
                  stagger: const Duration(milliseconds: 50),
                  child: _StackCluster(PortfolioData.stack[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StackCluster extends StatelessWidget {
  const _StackCluster(this.cluster);

  final TechCluster cluster;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            cluster.title.toUpperCase(),
            style: AppTextStyles.stackClusterTitle
                .copyWith(color: palette.accent),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < cluster.items.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == cluster.items.length - 1 ? 0 : 9,
              ),
              child: Text(
                cluster.items[i],
                style: AppTextStyles.stackItem
                    .copyWith(color: palette.textPrimary),
              ),
            ),
        ],
      ),
    );
  }
}
