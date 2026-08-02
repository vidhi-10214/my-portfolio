import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// `#ai` — feature rows on the left, the chatbot pipeline diagram on the right.
///
/// The section head here is deliberately not width-capped: the markup puts it
/// inside `.ai-inner` rather than `.section-head`, so the description runs the
/// full content width.
class AiSection extends StatelessWidget {
  const AiSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;
    final narrow = responsive.at(Breakpoints.navCollapse);
    final width = MediaQuery.sizeOf(context).width;

    return SectionShell(
      child: Padding(
        // `.ai-inner { padding: 84px 48px }`.
        padding: EdgeInsets.symmetric(
          horizontal: narrow ? 28 : 48,
          vertical: narrow ? 56 : 84,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RevealOnScroll(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('AI ENGINEERING'),
                  const SizedBox(height: 18),
                  Text(
                    PortfolioData.aiTitle,
                    style: AppTextStyles.sectionTitle(width)
                        .copyWith(color: palette.aiTitle),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    PortfolioData.aiDesc,
                    style: AppTextStyles.sectionDesc
                        .copyWith(color: palette.aiDesc),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            if (narrow)
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _AiFeatureList(),
                  SizedBox(height: 32),
                  _PipelineBox(),
                ],
              )
            else
              const Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 11, child: _AiFeatureList()),
                  SizedBox(width: 56),
                  Expanded(flex: 9, child: _PipelineBox()),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _AiFeatureList extends StatelessWidget {
  const _AiFeatureList();

  @override
  Widget build(BuildContext context) {
    final features = PortfolioData.aiFeatures;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < features.length; i++)
          RevealOnScroll.staggered(
            index: i,
            stagger: const Duration(milliseconds: 70),
            child: _AiFeatureRow(
              feature: features[i],
              isLast: i == features.length - 1,
            ),
          ),
      ],
    );
  }
}

class _AiFeatureRow extends StatelessWidget {
  const _AiFeatureRow({required this.feature, required this.isLast});

  final AiFeature feature;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: palette.aiFeatureDivider)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.aiFeatureIconBg,
              borderRadius: BorderRadius.circular(9),
            ),
            child: AppSvgIcon(
              feature.icon,
              size: 18,
              color: palette.aiFeatureIconFg,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature.title,
                  style: AppTextStyles.aiFeatureTitle
                      .copyWith(color: palette.aiOnDark),
                ),
                const SizedBox(height: 4),
                Text(
                  feature.description,
                  style: AppTextStyles.aiFeatureDesc
                      .copyWith(color: palette.aiDesc),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// `.pipeline-box` — nodes cascading in from the left, separated by arrows.
class _PipelineBox extends StatelessWidget {
  const _PipelineBox();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final nodes = PortfolioData.pipeline;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: palette.pipelineBoxBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: palette.pipelineBoxBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Text(
              PortfolioData.pipelineLabel,
              style: AppTextStyles.pipelineLabel
                  .copyWith(color: palette.pipelineLabel),
            ),
          ),
          for (var i = 0; i < nodes.length; i++) ...[
            if (i > 0)
              RevealOnScroll.staggered(
                index: i * 2 - 1,
                stagger: const Duration(milliseconds: 120),
                offset: const Offset(-12, 0),
                threshold: 0.2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    '↓',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: palette.accent, fontSize: 14),
                  ),
                ),
              ),
            RevealOnScroll.staggered(
              index: i * 2,
              stagger: const Duration(milliseconds: 120),
              offset: const Offset(-12, 0),
              threshold: 0.2,
              child: _PipelineNodeTile(nodes[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _PipelineNodeTile extends StatelessWidget {
  const _PipelineNodeTile(this.node);

  final PipelineNode node;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 13),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: palette.pipelineNodeBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: node.isAccent
              ? const Color(0xFF6366F1)
              : palette.pipelineNodeBorder,
        ),
      ),
      child: Text(
        node.text,
        style: AppTextStyles.pipelineNode.copyWith(
          color: node.isAccent
              ? (context.isDark
                  ? const Color(0xFFC7D2FE)
                  : palette.pipelineNodeText)
              : palette.pipelineNodeText,
        ),
      ),
    );
  }
}
