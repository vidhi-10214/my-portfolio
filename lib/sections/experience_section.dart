import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/experience_card.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// `#experience` — a vertical timeline of roles.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final entries = PortfolioData.experience;
    final narrow = context.responsive.at(Breakpoints.tablet);

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'EXPERIENCE',
            title: PortfolioData.experienceTitle,
          ),
          Stack(
            children: [
              // The guide line runs between the first and last dots.
              Positioned(
                left: 11,
                top: 8,
                bottom: 8,
                child: Container(width: 2, color: palette.border),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < entries.length; i++)
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: i == entries.length - 1 ? 0 : 52,
                      ),
                      child: RevealOnScroll(
                        duration: const Duration(milliseconds: 650),
                        offset: const Offset(-16, 0),
                        threshold: 0.15,
                        child: _TimelineItem(
                          entry: entries[i],
                          narrow: narrow,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.entry, required this.narrow});

  final ExperienceEntry entry;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.cardBg,
              shape: BoxShape.circle,
              border: Border.all(color: palette.accent, width: 2),
            ),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: palette.accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(child: ExperienceCard(entry: entry, narrow: narrow)),
      ],
    );
  }
}
