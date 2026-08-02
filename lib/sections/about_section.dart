import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/rich_paragraph.dart';

/// `#about` — narrative copy beside a vertical rail of career milestones.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final stacked = context.responsive.at(Breakpoints.navCollapse);

    const text = RevealOnScroll(child: _AboutText());
    const rail = RevealOnScroll(
      delay: Duration(milliseconds: 160),
      child: _AboutRail(),
    );

    return SectionShell(
      child: stacked
          ? const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [text, SizedBox(height: 48), rail],
            )
          : const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: text),
                SizedBox(width: 72),
                Expanded(child: rail),
              ],
            ),
    );
  }
}

class _AboutText extends StatelessWidget {
  const _AboutText();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('ABOUT'),
        const SizedBox(height: 18),
        for (var i = 0; i < PortfolioData.aboutParagraphs.length; i++) ...[
          if (i > 0) const SizedBox(height: 20),
          RichParagraph(
            PortfolioData.aboutParagraphs[i],
            style: AppTextStyles.aboutBody
                .copyWith(color: palette.textSecondary),
          ),
        ],
      ],
    );
  }
}

/// `.about-rail` — a 2px guide line with ringed dots marking each entry.
class _AboutRail extends StatelessWidget {
  const _AboutRail();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.only(top: 38),
      // The guide line has to match the height of the entries beside it.
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 2, color: palette.border),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < PortfolioData.rail.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == PortfolioData.rail.length - 1 ? 0 : 28,
                        ),
                        child: _RailItem(PortfolioData.rail[i]),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem(this.entry);

  final RailEntry entry;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -33,
          top: 4,
          child: Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: palette.cardBg,
              shape: BoxShape.circle,
              border: Border.all(color: palette.accent, width: 2),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              entry.year,
              style: AppTextStyles.railYear.copyWith(color: palette.accent),
            ),
            const SizedBox(height: 5),
            Text(
              entry.title,
              style:
                  AppTextStyles.railTitle.copyWith(color: palette.textPrimary),
            ),
            const SizedBox(height: 3),
            Text(
              entry.subtitle,
              style:
                  AppTextStyles.railSub.copyWith(color: palette.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
