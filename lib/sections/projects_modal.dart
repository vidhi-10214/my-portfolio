import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/constants/app_dimens.dart';
import '../core/constants/app_icons.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_launcher.dart';
import '../data/portfolio_data.dart';
import '../models/project.dart';
import '../widgets/app_button.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/glass_card.dart';
import '../widgets/hover_builder.dart';
import '../widgets/layout.dart';
import '../widgets/skill_chip.dart';

/// Opens `.projects-modal` — a bottom sheet capped at 88% of the viewport,
/// dismissed by the backdrop, the close button, or Escape.
Future<void> showAllProjectsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    transitionAnimationController: null,
    builder: (context) => const _AllProjectsSheet(),
  );
}

class _AllProjectsSheet extends StatelessWidget {
  const _AllProjectsSheet();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    final narrow = responsive.at(Breakpoints.smPlus);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: Focus(
        autofocus: true,
        child: Container(
          constraints: BoxConstraints(maxHeight: maxHeight),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppDimens.sectionRadius),
            ),
            border: Border(top: BorderSide(color: palette.border)),
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              narrow ? 20 : 40,
              narrow ? 28 : 36,
              narrow ? 20 : 40,
              narrow ? 40 : 48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SheetHeader(),
                const SizedBox(height: 36),
                // Material caps the sheet's width well below the viewport on
                // desktop, so the column count has to follow the sheet's own
                // width — picking it from the screen width squeezes three
                // columns into 560px and clips the longer store labels.
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final columns = width >= 860 ? 3 : (width >= 520 ? 2 : 1);
                    return ResponsiveGrid(
                      columns: columns,
                      spacing: 20,
                      children: [
                        for (final project in PortfolioData.projects)
                          _ModalProjectCard(project: project),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Eyebrow('ALL PROJECTS'),
              const SizedBox(height: 6),
              Text(
                '${PortfolioData.projects.length} shipped applications',
                style:
                    AppTextStyles.modalTitle.copyWith(color: palette.primary),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        HoverBuilder(
          onTap: () => Navigator.of(context).maybePop(),
          builder: (context, hovered) => AnimatedContainer(
            duration: AppDurations.fast,
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: hovered ? palette.accentSoft : palette.cardBg,
              shape: BoxShape.circle,
              border: Border.all(color: palette.border),
            ),
            child: AppSvgIcon(
              AppIcons.close,
              size: 20,
              color: hovered ? palette.accent : palette.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

/// `.modal-project-card` — the condensed variant shown in the sheet grid.
class _ModalProjectCard extends StatelessWidget {
  const _ModalProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GlassCard(
      hoverFill: true,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                project.name,
                style: AppTextStyles.modalProjectName
                    .copyWith(color: palette.primary),
              ),
              StatusPill(
                label: project.modalStatusLabel,
                status: project.status,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            project.tagline,
            style: AppTextStyles.modalProjectSub
                .copyWith(color: palette.textSecondary),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tag in project.tagsForModal) SkillChip(tag),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              for (final stat in project.modalStats)
                Text(
                  stat,
                  style:
                      AppTextStyles.modalStat.copyWith(color: palette.accent),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final link in project.linksForModal)
                StoreButton(
                  label: link.label,
                  icon: link.icon,
                  compact: true,
                  showIcon: false,
                  onPressed: link.isEnabled
                      ? () => LinkLauncher.open(link.url!)
                      : null,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
