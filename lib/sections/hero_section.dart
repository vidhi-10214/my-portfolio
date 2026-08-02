import 'package:flutter/material.dart';

import '../core/constants/app_assets.dart';
import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/resume_downloader.dart';
import '../core/utils/section_navigator.dart';
import '../data/portfolio_data.dart';
import '../models/content_models.dart';
import '../widgets/animated_counter_text.dart';
import '../widgets/app_button.dart';
import '../widgets/entrance_animation.dart';
import '../widgets/layout.dart';
import '../widgets/shimmer_text.dart';

/// `.hero` — full-viewport, two-column, with the code card and floating photo
/// on the right and glow gradients that drift as the page scrolls.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.navigator});

  final SectionNavigator navigator;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final stacked = responsive.at(Breakpoints.laptop);

    return AnimatedBuilder(
      animation: navigator,
      builder: (context, child) {
        // `heroParallax()` drifted the background at 0.3× scroll speed.
        final shift = navigator.offset * 0.3;
        return Container(
          constraints: BoxConstraints(minHeight: viewportHeight),
          // `.hero { display: flex; align-items: center }`.
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: palette.bg,
            gradient: RadialGradient(
              center: Alignment(0.64, -0.84 + shift / viewportHeight),
              radius: 0.9,
              colors: [palette.glow1, palette.bg.withValues(alpha: 0)],
              stops: const [0, 0.7],
            ),
          ),
          child: child,
        );
      },
      child: Padding(
        padding: EdgeInsets.only(
          top: stacked ? 120 : 140,
          bottom: 80,
        ),
        child: ResponsivePadding(
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // `.hero-visual { order: -1 }` moves the card above the
                    // copy once the grid collapses.
                    const EntranceAnimation(
                      index: 5,
                      child: Center(
                        child: SizedBox(
                          width: 340,
                          child: _HeroVisual(compact: true),
                        ),
                      ),
                    ),
                    const SizedBox(height: 80),
                    _HeroCopy(navigator: navigator),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 115, child: _HeroCopy(navigator: navigator)),
                    const SizedBox(width: 64),
                    const Expanded(
                      flex: 85,
                      child: EntranceAnimation(index: 5, child: _HeroVisual()),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.navigator});

  final SectionNavigator navigator;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final headlineStyle = AppTextStyles.heroHeadline(width);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EntranceAnimation(index: 0, child: _AvailabilityKicker()),
        const SizedBox(height: 24),
        EntranceAnimation(
          index: 1,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: PortfolioData.headlineLead),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: ShimmerText(
                    PortfolioData.headlineAccent,
                    style: headlineStyle,
                  ),
                ),
                TextSpan(text: PortfolioData.headlineTail),
              ],
            ),
            style: headlineStyle.copyWith(color: palette.primary),
          ),
        ),
        const SizedBox(height: 24),
        EntranceAnimation(
          index: 2,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              PortfolioData.heroSubtitle,
              style: AppTextStyles.heroSub
                  .copyWith(color: palette.textSecondary),
            ),
          ),
        ),
        const SizedBox(height: 36),
        EntranceAnimation(
          index: 3,
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              PrimaryButton(
                label: 'View projects',
                showArrow: true,
                onPressed: () => navigator.scrollTo(SectionId.projects),
              ),
              PrimaryButton(
                label: 'Download résumé',
                variant: AppButtonVariant.secondary,
                onPressed: ResumeDownloader.download,
              ),
              PrimaryButton(
                label: 'Get in touch',
                variant: AppButtonVariant.secondary,
                onPressed: () => navigator.scrollTo(SectionId.contact),
              ),
            ],
          ),
        ),
        const SizedBox(height: 56),
        const EntranceAnimation(index: 4, child: _HeroStats()),
      ],
    );
  }
}

/// `.hero-kicker` — a pulsing green dot beside a gradient-filled status line.
class _AvailabilityKicker extends StatefulWidget {
  const _AvailabilityKicker();

  @override
  State<_AvailabilityKicker> createState() => _AvailabilityKickerState();
}

class _AvailabilityKickerState extends State<_AvailabilityKicker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 8,
          height: 8,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = Curves.easeOut.transform(_controller.value);
              return Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // `pulse-ring`: scale 1 → 2.4 while fading 0.6 → 0.
                  Transform.scale(
                    scale: 1 + 1.4 * t,
                    child: Container(
                      decoration: BoxDecoration(
                        color: palette.success.withValues(alpha: 0.6 * (1 - t)),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: palette.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        // Flexible so the kicker wraps onto a second line on narrow phones
        // instead of running past the gutter.
        Flexible(
          child: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [palette.success, const Color(0xFF6EE7B7)],
            ).createShader(bounds),
            child: Text(
              PortfolioData.availability,
              style: AppTextStyles.heroKicker.copyWith(color: palette.success),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroStats extends StatelessWidget {
  const _HeroStats();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;

    final stats = [
      for (final (value, label) in PortfolioData.heroStats)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedCounterText(
              value,
              style: AppTextStyles.heroStatNum.copyWith(color: palette.primary),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.heroStatLabel
                  .copyWith(color: palette.textSecondary),
            ),
          ],
        ),
    ];

    // Below 900px the three stats spread across equal columns.
    if (responsive.at(Breakpoints.laptop)) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < stats.length; i++) ...[
            if (i > 0) const SizedBox(width: 20),
            Expanded(child: stats[i]),
          ],
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) const SizedBox(width: 40),
          stats[i],
        ],
      ],
    );
  }
}

/// The code card plus the photo that overhangs its bottom-left corner.
class _HeroVisual extends StatelessWidget {
  const _HeroVisual({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final photoWidth = responsive.at(Breakpoints.xs) ? 100.0 : 120.0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        const _CodeCard(),
        if (compact)
          Positioned(
            bottom: -48,
            left: 0,
            right: 0,
            child: Center(child: _HeroPhoto(width: photoWidth)),
          )
        else
          const Positioned(
            bottom: -44,
            left: -36,
            child: _HeroPhoto(width: 160),
          ),
      ],
    );
  }
}

/// `.hero-card` — the dark, 1°-rotated terminal panel with a slow glow pulse.
class _CodeCard extends StatefulWidget {
  const _CodeCard();

  @override
  State<_CodeCard> createState() => _CodeCardState();
}

class _CodeCardState extends State<_CodeCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat(reverse: true);

  bool _hovered = false;

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedBuilder(
        animation: _glow,
        builder: (context, child) {
          final pulse = Curves.easeInOut.transform(_glow.value);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: AppCurves.easeOutExpo,
            transform: Matrix4.identity()
              // `rotate(1deg)`, settling to 0 and lifting 4px on hover.
              ..translateByDouble(0, _hovered ? -4 : 0, 0, 1)
              ..rotateZ(_hovered ? 0 : 0.01745),
            transformAlignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF070910), Color(0xFF060810)],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: palette.shadow(0.4),
                  blurRadius: 60,
                  spreadRadius: -20,
                  offset: const Offset(0, 30),
                ),
                BoxShadow(
                  color: palette.accent.withValues(alpha: 0.12 * pulse),
                  blurRadius: 40,
                ),
              ],
            ),
            child: child,
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0x14FFFFFF)),
                      ),
                    ),
                    child: Row(
                      children: [
                        for (var i = 0; i < 3; i++) ...[
                          if (i > 0) const SizedBox(width: 7),
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: Color(0x2EFFFFFF),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(22, 22, 22, 26),
                    child: _CodeBody(),
                  ),
                ],
              ),
              // `::before` — an indigo bloom in the card's top-right corner.
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0.7, -1),
                        radius: 0.8,
                        colors: [
                          const Color(0xFF6366F1).withValues(alpha: 0.25),
                          const Color(0x006366F1),
                        ],
                        stops: const [0, 0.7],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CodeBody extends StatelessWidget {
  const _CodeBody();

  static const Map<CodeTokenType, Color> _tokenColors = {
    CodeTokenType.plain: Color(0xFFCBD2E1),
    CodeTokenType.keyword: Color(0xFFA5B4FC),
    CodeTokenType.string: Color(0xFF86EFAC),
    CodeTokenType.comment: Color(0xFF6B7280),
    CodeTokenType.function: Color(0xFFFBBF24),
  };

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyles.codeBody;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final line in PortfolioData.heroCode)
          if (line.isEmpty)
            SizedBox(height: base.fontSize! * base.height!)
          else
            Text.rich(
              TextSpan(
                children: [
                  for (final token in line)
                    TextSpan(
                      text: token.text,
                      style: base.copyWith(color: _tokenColors[token.type]),
                    ),
                ],
              ),
              softWrap: false,
              overflow: TextOverflow.clip,
            ),
      ],
    );
  }
}

/// `.hero-photo` — a 2:3 portrait that floats on a 6s loop behind an indigo
/// gradient sheen, framed by a page-coloured border.
class _HeroPhoto extends StatefulWidget {
  const _HeroPhoto({required this.width});

  final double width;

  @override
  State<_HeroPhoto> createState() => _HeroPhotoState();
}

class _HeroPhotoState extends State<_HeroPhoto>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Samples the CSS keyframe track at 0 / 33 / 66 / 100%.
  double _keyframe(double t, List<double> values) {
    const stops = [0.0, 0.33, 0.66, 1.0];
    for (var i = 0; i < stops.length - 1; i++) {
      if (t <= stops[i + 1]) {
        final local = (t - stops[i]) / (stops[i + 1] - stops[i]);
        return values[i] +
            (values[i + 1] - values[i]) * Curves.easeInOut.transform(local);
      }
    }
    return values.last;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedBuilder(
      animation: _controller,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          AppAssets.profilePhoto,
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.8), // `object-position: center 10%`
        ),
      ),
      builder: (context, child) {
        final t = _controller.value;
        final lift = _keyframe(t, [0, -8, -4, 0]);
        final tilt = _keyframe(t, [0, 0.5, -0.3, 0]) * 0.0174533;
        final sheen = _keyframe(t, [0.4, 1, 0.6, 0.4]);

        return Transform.translate(
          offset: Offset(0, lift),
          child: Transform.rotate(
            angle: tilt,
            child: Container(
              width: widget.width,
              height: widget.width * 1.5, // aspect-ratio: 2 / 3
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: palette.bg, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: palette.shadow(0.3),
                    blurRadius: 28,
                    spreadRadius: -10,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  child!,
                  IgnorePointer(
                    child: Opacity(
                      opacity: sheen,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              palette.accent.withValues(alpha: 0.3),
                              Colors.transparent,
                              palette.accent2.withValues(alpha: 0.2),
                            ],
                            stops: const [0, 0.5, 1],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
