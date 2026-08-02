import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';
import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import 'reveal_on_scroll.dart';

/// `.wrap` — centres content at `--max-w` with the responsive side gutter.
class ResponsivePadding extends StatelessWidget {
  const ResponsivePadding({
    super.key,
    required this.child,
    this.maxWidth = Breakpoints.contentMaxWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final gutter = context.responsive.gutter;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: gutter),
          child: child,
        ),
      ),
    );
  }
}

/// A page section: optional tinted background, hairline top/bottom rules, the
/// `.section-pad` vertical rhythm, and a centred `.wrap` inside.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.child,
    this.background,
    this.bordered = false,
    this.verticalPadding = AppDimens.sectionPadding,
    this.sectionKey,
  });

  final Widget child;
  final Color? background;

  /// Adds the 1px `--border` rules the tinted sections carry.
  final bool bordered;
  final double verticalPadding;
  final Key? sectionKey;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final responsive = context.responsive;
    // Sections breathe less on phones, matching how the CSS padding reads
    // against a much narrower viewport.
    final pad = responsive.isMobile ? verticalPadding * 0.62 : verticalPadding;

    return AnimatedContainer(
      key: sectionKey,
      duration: AppDurations.themeSwitch,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: pad),
      decoration: BoxDecoration(
        color: background,
        border: bordered
            ? Border(
                top: BorderSide(color: palette.border),
                bottom: BorderSide(color: palette.border),
              )
            : null,
      ),
      child: ResponsivePadding(child: child),
    );
  }
}

/// `.eyebrow` — a mono label preceded by a 16px accent rule.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? context.palette.accent;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 16, height: 1.5, color: tint),
        const SizedBox(width: 8),
        Text(text, style: AppTextStyles.eyebrow.copyWith(color: tint)),
      ],
    );
  }
}

/// `.section-head` — eyebrow, title, optional description, capped at 640px.
class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.eyebrow,
    required this.title,
    this.description,
    this.titleColor,
    this.descriptionColor,
    this.eyebrowColor,
    this.reveal = true,
    this.bottomGap = AppDimens.sectionHeadGap,
  });

  final String eyebrow;
  final String title;
  final String? description;
  final Color? titleColor;
  final Color? descriptionColor;
  final Color? eyebrowColor;
  final bool reveal;
  final double bottomGap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;

    final content = ConstrainedBox(
      constraints:
          const BoxConstraints(maxWidth: AppDimens.sectionHeadMaxWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(eyebrow, color: eyebrowColor),
          const SizedBox(height: 18),
          Text(
            title,
            style: AppTextStyles.sectionTitle(width)
                .copyWith(color: titleColor ?? palette.primary),
          ),
          if (description != null) ...[
            const SizedBox(height: 14),
            Text(
              description!,
              style: AppTextStyles.sectionDesc
                  .copyWith(color: descriptionColor ?? palette.textSecondary),
            ),
          ],
          SizedBox(height: bottomGap),
        ],
      ),
    );

    return Align(
      alignment: Alignment.centerLeft,
      child: reveal ? RevealOnScroll(child: content) : content,
    );
  }
}

/// A responsive grid that lays children out in a fixed column count with an
/// even gap — the Flutter stand-in for `display:grid` with
/// `grid-template-columns: repeat(n, 1fr)`.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.columns,
    required this.children,
    this.spacing = 20,
    this.runSpacing,
    this.stretch = true,
  });

  final int columns;
  final List<Widget> children;
  final double spacing;
  final double? runSpacing;

  /// When true every cell in a row matches the tallest — the default `grid`
  /// behaviour. Set false for cards that should hug their content.
  final bool stretch;

  @override
  Widget build(BuildContext context) {
    final gap = runSpacing ?? spacing;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        final rows = <Widget>[];
        for (var start = 0; start < children.length; start += columns) {
          final rowChildren = children.sublist(
            start,
            (start + columns).clamp(0, children.length),
          );
          rows.add(
            Row(
              crossAxisAlignment: stretch
                  ? CrossAxisAlignment.stretch
                  : CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < rowChildren.length; i++) ...[
                  if (i > 0) SizedBox(width: spacing),
                  SizedBox(width: columnWidth, child: rowChildren[i]),
                ],
                // Keeps a short final row left-aligned instead of stretching.
                if (rowChildren.length < columns)
                  SizedBox(
                    width: (columnWidth + spacing) *
                        (columns - rowChildren.length),
                  ),
              ],
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) SizedBox(height: gap),
              IntrinsicHeight(child: rows[i]),
            ],
          ],
        );
      },
    );
  }
}
