import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/constants/app_icons.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_launcher.dart';
import '../core/utils/section_navigator.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';
import '../widgets/rich_paragraph.dart';

/// "Recognition & milestones" — five cards that each lead somewhere: the
/// Play Store listing for the published app, the relevant section of the page
/// for everything else.
class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key, this.navigator});

  /// Supplied by the home screen so a card can scroll to the work it refers
  /// to. Left null in isolated tests, where the cards simply stay inert.
  final SectionNavigator? navigator;

  /// Resolves a card's destination, or null when there is nowhere to go.
  VoidCallback? _tapFor(Achievement achievement) {
    final url = achievement.linkUrl;
    if (url != null) return () => LinkLauncher.open(url);

    final section = achievement.targetSection;
    final nav = navigator;
    if (section != null && nav != null) return () => nav.scrollTo(section);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    final columns = responsive.pick(
      base: 3,
      below: {Breakpoints.mobile: 1, Breakpoints.laptop: 2},
    );

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'ACHIEVEMENTS',
            title: PortfolioData.achievementsTitle,
          ),
          ResponsiveGrid(
            columns: columns,
            spacing: 20,
            children: [
              for (var i = 0; i < PortfolioData.achievements.length; i++)
                RevealOnScroll.staggered(
                  index: i,
                  stagger: const Duration(milliseconds: 70),
                  child: _MilestoneCard(
                    achievement: PortfolioData.achievements[i],
                    onTap: _tapFor(PortfolioData.achievements[i]),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A milestone card.
///
/// Hovering runs one 300ms curve across every property at once — a 6px lift,
/// a soft shadow, an accent-tinted border and wash, and a slight tilt on the
/// icon — plus a single highlight sweep. The accent is used at low alpha
/// throughout rather than as a fill, so the card brightens without turning
/// violet.
class _MilestoneCard extends StatefulWidget {
  const _MilestoneCard({required this.achievement, required this.onTap});

  final Achievement achievement;
  final VoidCallback? onTap;

  @override
  State<_MilestoneCard> createState() => _MilestoneCardState();
}

class _MilestoneCardState extends State<_MilestoneCard>
    with TickerProviderStateMixin {
  late final AnimationController _hover;

  /// The highlight sweep — fired once per hover-in, independent of [_hover] so
  /// it finishes travelling even while the pointer rests on the card.
  late final AnimationController _sweep;

  late final CurvedAnimation _eased;

  @override
  void initState() {
    super.initState();
    _hover = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
      reverseDuration: const Duration(milliseconds: 260),
    );
    _sweep = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    _eased = CurvedAnimation(
      parent: _hover,
      curve: AppCurves.easeOutExpo,
      reverseCurve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _eased.dispose();
    _hover.dispose();
    _sweep.dispose();
    super.dispose();
  }

  void _onEnter() {
    _hover.forward();
    _sweep.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final dark = context.isDark;
    final enabled = widget.onTap != null;
    const radius = BorderRadius.all(Radius.circular(AppDimens.cardRadius));

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => _onEnter(),
      onExit: (_) => _hover.reverse(),
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedBuilder(
          animation: Listenable.merge([_eased, _sweep]),
          builder: (context, _) {
            final t = _eased.value;

            return Transform.translate(
              offset: Offset(0, -6 * t),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  boxShadow: t == 0
                      ? null
                      : [
                          // Depth, then a barely-there accent halo under it.
                          BoxShadow(
                            color: palette.shadow(dark ? 0.45 * t : 0.10 * t),
                            blurRadius: 34,
                            spreadRadius: -18,
                            offset: Offset(0, 18 * t),
                          ),
                          BoxShadow(
                            color:
                                palette.accent.withValues(alpha: 0.13 * t),
                            blurRadius: 30,
                            spreadRadius: -16,
                            offset: Offset(0, 12 * t),
                          ),
                        ],
                ),
                child: ClipRRect(
                  borderRadius: radius,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      // Composited against the card fill so the wash reads as
                      // a tint of the surface, never as a coloured panel.
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.alphaBlend(
                            palette.accent.withValues(alpha: 0.10 * t),
                            palette.cardBg,
                          ),
                          Color.alphaBlend(
                            palette.accent.withValues(alpha: 0.015 * t),
                            palette.cardBg,
                          ),
                        ],
                      ),
                      border: Border.all(
                        color: Color.lerp(
                          palette.border,
                          palette.accent
                              .withValues(alpha: dark ? 0.50 : 0.40),
                          t,
                        )!,
                      ),
                    ),
                    child: Stack(
                      children: [
                        _CardContent(
                          achievement: widget.achievement,
                          progress: t,
                          showArrow: enabled,
                        ),
                        Positioned.fill(
                          child: IgnorePointer(
                            child: _HighlightSweep(
                              progress: _sweep.value,
                              intensity: t,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({
    required this.achievement,
    required this.progress,
    required this.showArrow,
  });

  final Achievement achievement;
  final double progress;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final t = progress;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MilestoneBadge(icon: achievement.icon, progress: t),
              const Spacer(),
              if (showArrow)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Transform.translate(
                    offset: Offset(3 * t, -3 * t),
                    child: AppSvgIcon(
                      AppIcons.arrowUpRight,
                      size: 16,
                      color: Color.lerp(
                        palette.textSecondary.withValues(alpha: 0.45),
                        palette.accent,
                        t,
                      )!,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            achievement.title,
            style: AppTextStyles.achTitle.copyWith(color: palette.textPrimary),
          ),
          const SizedBox(height: 10),
          RichParagraph(
            RichLine([
              TextSpanPart(achievement.description),
              if (achievement.linkLabel != null)
                TextSpanPart(achievement.linkLabel!, link: achievement.linkUrl),
            ]),
            style: AppTextStyles.achDesc.copyWith(color: palette.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// The icon swatch: a soft accent gradient that deepens, scales, and tilts a
/// few degrees with the card's hover — no solid fill, no colour inversion.
class _MilestoneBadge extends StatelessWidget {
  const _MilestoneBadge({required this.icon, required this.progress});

  final String icon;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final dark = context.isDark;
    final t = progress;

    // Light mode darkens toward indigo-700 on hover; dark mode lifts toward
    // the lighter accent. Either way contrast increases, not saturation.
    final iconColor = Color.lerp(
      palette.accent,
      dark ? palette.accent2 : const Color(0xFF4338CA),
      t,
    )!;

    return Transform.rotate(
      angle: -0.055 * t,
      child: Transform.scale(
        scale: 1 + 0.07 * t,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                palette.accent
                    .withValues(alpha: (dark ? 0.16 : 0.10) + 0.10 * t),
                palette.accent
                    .withValues(alpha: (dark ? 0.07 : 0.04) + 0.05 * t),
              ],
            ),
            border: Border.all(
              color: palette.accent.withValues(alpha: 0.12 + 0.26 * t),
            ),
          ),
          child: AppSvgIcon(icon, size: 19, color: iconColor),
        ),
      ),
    );
  }
}

/// A diagonal band of light that travels once across the card on hover-in.
///
/// The band is a three-stop gradient whose stops slide across the box, so it
/// needs no layout measurement and costs one repaint per frame.
class _HighlightSweep extends StatelessWidget {
  const _HighlightSweep({required this.progress, required this.intensity});

  /// 0…1 travel of the sweep.
  final double progress;

  /// The card's hover value — leaving mid-sweep fades the band out with it.
  final double intensity;

  @override
  Widget build(BuildContext context) {
    if (progress == 0 || progress == 1 || intensity == 0) {
      return const SizedBox.shrink();
    }

    final dark = context.isDark;
    final tint = dark ? Colors.white : context.palette.accent;
    final head = -0.4 + 1.8 * Curves.easeInOut.transform(progress);
    // Peaks at the midpoint so the band never pops in or cuts off.
    final alpha =
        math.sin(math.pi * progress) * (dark ? 0.07 : 0.05) * intensity;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            tint.withValues(alpha: 0),
            tint.withValues(alpha: alpha),
            tint.withValues(alpha: 0),
          ],
          stops: [
            (head - 0.22).clamp(0.0, 1.0),
            head.clamp(0.0, 1.0),
            (head + 0.22).clamp(0.0, 1.0),
          ],
        ),
      ),
    );
  }
}
