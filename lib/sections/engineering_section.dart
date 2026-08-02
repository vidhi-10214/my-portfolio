import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/glass_card.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// "Engineering beyond UI" — the capability grid plus the Clean Architecture
/// diagram.
class EngineeringSection extends StatelessWidget {
  const EngineeringSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;

    final columns = responsive.pick(
      base: 4,
      below: {Breakpoints.sm: 1, Breakpoints.laptop: 2},
    );

    return SectionShell(
      background: palette.surface,
      bordered: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'ENGINEERING EXCELLENCE',
            title: PortfolioData.engineeringTitle,
            description: PortfolioData.engineeringDesc,
          ),
          ResponsiveGrid(
            columns: columns,
            spacing: 18,
            children: [
              for (var i = 0; i < PortfolioData.capabilities.length; i++)
                RevealOnScroll.staggered(
                  index: i,
                  stagger: const Duration(milliseconds: 55),
                  child: _CapabilityCard(PortfolioData.capabilities[i]),
                ),
            ],
          ),
          const SizedBox(height: 52),
          const RevealOnScroll(child: _ArchitectureDiagram()),
        ],
      ),
    );
  }
}

class _CapabilityCard extends StatelessWidget {
  const _CapabilityCard(this.capability);

  final Capability capability;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GlassCard(
      hoverFill: true,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
      builder: (context, hovered) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          IconBadge(
            size: 36,
            hovered: hovered,
            child: AppSvgIcon(
              capability.icon,
              size: 18,
              color: hovered ? Colors.white : palette.accent,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            capability.title,
            style:
                AppTextStyles.archTitle.copyWith(color: palette.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            capability.description,
            style:
                AppTextStyles.archDesc.copyWith(color: palette.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// `.arch-diagram-v2` — three layer columns under a header, over a footer row
/// showing the dependency direction.
class _ArchitectureDiagram extends StatelessWidget {
  const _ArchitectureDiagram();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stacked = context.responsive.at(640);

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppDimens.panelRadius),
        border: Border.all(color: palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(36, 28, 36, 20),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: palette.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  PortfolioData.archDiagramEyebrow,
                  style: AppTextStyles.archDiagramEyebrow
                      .copyWith(color: palette.textSecondary),
                ),
                const SizedBox(height: 5),
                Text(
                  PortfolioData.archDiagramTitle,
                  style: AppTextStyles.archDiagramTitle
                      .copyWith(color: palette.textPrimary),
                ),
              ],
            ),
          ),
          _LayerRow(stacked: stacked),
          const _DependencyFlow(),
        ],
      ),
    );
  }
}

class _LayerRow extends StatelessWidget {
  const _LayerRow({required this.stacked});

  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final layers = PortfolioData.archLayers;

    final cells = [
      for (var i = 0; i < layers.length; i++)
        RevealOnScroll.staggered(
          index: i,
          stagger: const Duration(milliseconds: 100),
          offset: const Offset(0, 24),
          threshold: 0.1,
          child: _LayerColumn(
            layer: layers[i],
            isLast: i == layers.length - 1,
            stacked: stacked,
          ),
        ),
    ];

    final border = BorderSide(color: palette.border);

    if (stacked) {
      return DecoratedBox(
        decoration: BoxDecoration(border: Border(bottom: border)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: cells,
        ),
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(border: Border(bottom: border)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [for (final cell in cells) Expanded(child: cell)],
        ),
      ),
    );
  }
}

class _LayerColumn extends StatefulWidget {
  const _LayerColumn({
    required this.layer,
    required this.isLast,
    required this.stacked,
  });

  final ArchLayer layer;
  final bool isLast;
  final bool stacked;

  @override
  State<_LayerColumn> createState() => _LayerColumnState();
}

class _LayerColumnState extends State<_LayerColumn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final layer = widget.layer;
    final accent = layer.isCore ? palette.accent : layer.accent;
    final labelColor = accent ?? palette.textSecondary;

    final divider = BorderSide(color: palette.border);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        decoration: BoxDecoration(
          color: layer.isCore
              ? palette.accentSoft
              : (_hovered ? palette.surface2 : Colors.transparent),
          border: widget.isLast
              ? null
              : (widget.stacked
                  ? Border(bottom: divider)
                  : Border(right: divider)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: accent ?? palette.border,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  layer.label,
                  style: AppTextStyles.archLayerLabel
                      .copyWith(color: labelColor),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              layer.name,
              style: AppTextStyles.archLayerName
                  .copyWith(color: palette.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              layer.description,
              style: AppTextStyles.archLayerDesc
                  .copyWith(color: palette.textSecondary),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < layer.items.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i == layer.items.length - 1 ? 0 : 6,
                ),
                child: _LayerItem(
                  label: layer.items[i],
                  isCore: layer.isCore,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LayerItem extends StatelessWidget {
  const _LayerItem({required this.label, required this.isCore});

  final String label;
  final bool isCore;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: palette.cardBg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isCore ? palette.accent : palette.border,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.archLayerItem.copyWith(
          color: isCore ? palette.accent : palette.textSecondary,
        ),
      ),
    );
  }
}

class _DependencyFlow extends StatelessWidget {
  const _DependencyFlow();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final muted = AppTextStyles.archFlow.copyWith(color: palette.textSecondary);

    return Container(
      padding: const EdgeInsets.all(16),
      color: palette.codeBg,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 24,
        runSpacing: 8,
        children: [
          Text('Presentation', style: muted),
          Text('→', style: TextStyle(color: palette.accent, fontSize: 18)),
          Text('Data', style: muted),
          Text('→', style: TextStyle(color: palette.accent, fontSize: 18)),
          Text(
            'Domain',
            style: AppTextStyles.archFlow.copyWith(color: palette.accent),
          ),
          Text(PortfolioData.archFlowNote, style: muted),
        ],
      ),
    );
  }
}
