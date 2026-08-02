import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/link_launcher.dart';
import '../core/utils/resume_downloader.dart';
import '../data/portfolio_data.dart';
import '../widgets/app_button.dart';
import '../widgets/layout.dart';
import '../widgets/reveal_on_scroll.dart';

/// `#contact` — the closing call-to-action panel. It keeps its dark treatment
/// in both themes: flat `--code-bg` in dark, an indigo gradient in light.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final narrow = context.responsive.isMobile;

    return SectionShell(
      child: RevealOnScroll(
        scaleFrom: 0.97,
        offset: Offset.zero,
        duration: const Duration(milliseconds: 800),
        threshold: 0.1,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: 32,
            vertical: narrow ? 64 : 96,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: palette.contactGradient,
              stops: palette.contactGradient.length == 3
                  ? const [0, 0.6, 1]
                  : null,
            ),
            borderRadius: BorderRadius.circular(AppDimens.sectionRadius),
            border: Border.all(
              color: context.isDark
                  ? const Color(0x0FFFFFFF)
                  : palette.accent.withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            children: [
              Text(
                PortfolioData.contactHeadline,
                textAlign: TextAlign.center,
                style: AppTextStyles.contactHeadline(width)
                    .copyWith(color: Colors.white),
              ),
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Text(
                  PortfolioData.contactSub,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.contactSub
                      .copyWith(color: const Color(0xFF9CA3AF)),
                ),
              ),
              const SizedBox(height: 44),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 14,
                runSpacing: 14,
                children: [
                  PrimaryButton(
                    label: 'Email me',
                    variant: AppButtonVariant.accent,
                    showArrow: true,
                    onPressed: () => LinkLauncher.open(PortfolioData.emailUrl),
                  ),
                  PrimaryButton(
                    label: 'Download résumé',
                    variant: AppButtonVariant.secondary,
                    backgroundOverride: const Color(0x0FFFFFFF),
                    foregroundOverride: Colors.white,
                    borderOverride: const Color(0x29FFFFFF),
                    onPressed: ResumeDownloader.download,
                  ),
                ],
              ),
              const SizedBox(height: 56),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 36,
                runSpacing: 16,
                children: [
                  SocialButton(
                    label: PortfolioData.email,
                    onPressed: () => LinkLauncher.open(PortfolioData.emailUrl),
                  ),
                  SocialButton(
                    label: 'LinkedIn',
                    onPressed: () => LinkLauncher.open(PortfolioData.linkedIn),
                  ),
                  const SocialButton(label: PortfolioData.location),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// `.contact-link` — a muted link that brightens to white on hover, lifts 2px,
/// and grows an underline from the left.
///
/// It shares the milestone cards' timing and easing so the two sections feel
/// like the same interaction language. Items without an [onPressed] (the
/// location) render the same shape with the hover value pinned at zero, which
/// keeps the row's baselines aligned.
class SocialButton extends StatefulWidget {
  const SocialButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton>
    with SingleTickerProviderStateMixin {
  static const Color _rest = Color(0xFFCBD5E1);

  // Built eagerly rather than lazily: the inert location label never drives
  // them, and a `late final` field would otherwise first initialise inside
  // `dispose()`, after the element has been deactivated.
  late final AnimationController _hover;
  late final CurvedAnimation _eased;

  bool get _enabled => widget.onPressed != null;

  @override
  void initState() {
    super.initState();
    _hover = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 240),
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
    super.dispose();
  }

  Widget _body(double t) {
    // The text sizes the stack; the rule is positioned across that width and
    // scaled by the hover value, so it grows out from the left edge.
    return Transform.translate(
      offset: Offset(0, -2 * t),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Text(
              widget.label,
              style: AppTextStyles.contactLink.copyWith(
                color: Color.lerp(_rest, Colors.white, t),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 1.4,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: t,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.35 + 0.45 * t),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_enabled) return _body(0);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _hover.forward(),
      onExit: (_) => _hover.reverse(),
      child: GestureDetector(
        onTap: widget.onPressed,
        behavior: HitTestBehavior.opaque,
        child: AnimatedBuilder(
          animation: _eased,
          builder: (context, _) => _body(_eased.value),
        ),
      ),
    );
  }
}
