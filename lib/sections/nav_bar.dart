import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/constants/app_icons.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import '../core/utils/section_navigator.dart';
import '../data/portfolio_data.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/hover_builder.dart';
import '../widgets/layout.dart';

/// The nav links, in the order the header lists them.
const List<(String, SectionId)> navDestinations = [
  ('Projects', SectionId.projects),
  ('AI Engineering', SectionId.ai),
  ('Experience', SectionId.experience),
  ('Stack', SectionId.stack),
];

/// `.nav` — fixed, blurred, and growing a hairline bottom border once the page
/// has scrolled past 10px.
class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({
    super.key,
    required this.navigator,
    required this.themeController,
    required this.onOpenMenu,
  });

  final SectionNavigator navigator;
  final ThemeController themeController;
  final VoidCallback onOpenMenu;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;

    return AnimatedBuilder(
      animation: navigator,
      builder: (context, _) {
        final scrolled = navigator.isScrolled;
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: AnimatedContainer(
              duration: AppDurations.medium,
              height: AppDimens.navHeight,
              decoration: BoxDecoration(
                color: palette.navBg,
                border: Border(
                  bottom: BorderSide(
                    color: scrolled ? palette.border : Colors.transparent,
                  ),
                ),
              ),
              child: ResponsivePadding(
                child: Row(
                  children: [
                    const _NavLogo(),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: responsive.isNavCollapsed
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _ThemeToggle(controller: themeController),
                                  const SizedBox(width: 12),
                                  _IconSquareButton(
                                    icon: AppIcons.menu,
                                    onPressed: onOpenMenu,
                                    tooltip: 'Open menu',
                                  ),
                                ],
                              )
                            // Scrolls rather than overflows if a fallback font
                            // measures the links wider than the row.
                            : SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                reverse: true,
                                child: _NavLinks(
                                  navigator: navigator,
                                  themeController: themeController,
                                ),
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
    );
  }
}

class _NavLogo extends StatelessWidget {
  const _NavLogo();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: palette.accent,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          PortfolioData.name,
          style: AppTextStyles.navLogo.copyWith(color: palette.textPrimary),
        ),
      ],
    );
  }
}

class _NavLinks extends StatelessWidget {
  const _NavLinks({required this.navigator, required this.themeController});

  final SectionNavigator navigator;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (label, id) in navDestinations) ...[
          _NavLink(
            label: label,
            isActive: navigator.active == id,
            onTap: () => navigator.scrollTo(id),
          ),
          const SizedBox(width: 36),
        ],
        _ThemeToggle(controller: themeController),
        const SizedBox(width: 36),
        _NavCta(onTap: () => navigator.scrollTo(SectionId.contact)),
      ],
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => AnimatedDefaultTextStyle(
        duration: AppDurations.fast,
        style: AppTextStyles.navLink.copyWith(
          color: hovered || isActive
              ? palette.textPrimary
              : palette.textSecondary,
        ),
        child: Text(label),
      ),
    );
  }
}

class _NavCta extends StatelessWidget {
  const _NavCta({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => AnimatedContainer(
        duration: AppDurations.fast,
        transform: Matrix4.translationValues(0, hovered ? -1 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: hovered ? palette.btnPrimaryBgHover : palette.btnPrimaryBg,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          'Get in touch',
          style: AppTextStyles.navCta.copyWith(color: palette.btnPrimaryText),
        ),
      ),
    );
  }
}

/// `.theme-toggle` — a 38px bordered square showing a sun in dark mode and a
/// moon in light mode.
class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle({required this.controller});

  final ThemeController controller;

  @override
  Widget build(BuildContext context) {
    return _IconSquareButton(
      icon: context.isDark ? AppIcons.sun : AppIcons.moon,
      onPressed: controller.toggle,
      tooltip: context.isDark ? 'Switch to light mode' : 'Switch to dark mode',
    );
  }
}

class _IconSquareButton extends StatelessWidget {
  const _IconSquareButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  final String icon;
  final VoidCallback onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Tooltip(
      message: tooltip,
      child: HoverBuilder(
        onTap: onPressed,
        builder: (context, hovered) {
          final tint = hovered ? palette.accent : palette.textSecondary;
          return AnimatedContainer(
            duration: AppDurations.fast,
            width: 38,
            height: 38,
            alignment: Alignment.center,
            transform: Matrix4.translationValues(0, hovered ? -1 : 0, 0),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: hovered ? palette.accent : palette.border,
              ),
            ),
            child: AppSvgIcon(icon, size: 17, color: tint),
          );
        },
      ),
    );
  }
}

/// The mobile drawer. The original simply hid its links below 860px; this adds
/// the panel that requirement asked for, styled from the same tokens.
class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key, required this.navigator});

  final SectionNavigator navigator;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Drawer(
      backgroundColor: palette.surface,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _NavLogo(),
                  _IconSquareButton(
                    icon: AppIcons.close,
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close menu',
                  ),
                ],
              ),
              const SizedBox(height: 32),
              for (final (label, id) in navDestinations)
                _DrawerLink(
                  label: label,
                  isActive: navigator.active == id,
                  onTap: () {
                    Navigator.of(context).pop();
                    navigator.scrollTo(id);
                  },
                ),
              const SizedBox(height: 8),
              _DrawerLink(
                label: 'Get in touch',
                isActive: navigator.active == SectionId.contact,
                onTap: () {
                  Navigator.of(context).pop();
                  navigator.scrollTo(SectionId.contact);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        child: Row(
          children: [
            AnimatedContainer(
              duration: AppDurations.fast,
              width: 3,
              height: 18,
              color: isActive ? palette.accent : Colors.transparent,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTextStyles.navLink.copyWith(
                fontSize: 16,
                color: isActive ? palette.textPrimary : palette.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
