import 'package:flutter/material.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/layout.dart';

/// `footer` — copyright on the left, tagline on the right, above a hairline.
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stacked = context.responsive.isMobile;

    final copyright = Text(
      PortfolioData.footerCopyright,
      style: AppTextStyles.footerText.copyWith(color: palette.textSecondary),
    );
    final tagline = Text(
      PortfolioData.footerTagline,
      style:
          AppTextStyles.footerTextSmall.copyWith(color: palette.textSecondary),
    );
    final builtWith = Text(
      PortfolioData.footerBuiltWith,
      style:
          AppTextStyles.footerTextSmall.copyWith(color: palette.textSecondary),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: palette.border)),
      ),
      child: ResponsivePadding(
        child: stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  copyright,
                  const SizedBox(height: 16),
                  tagline,
                  const SizedBox(height: 8),
                  builtWith,
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [copyright, builtWith, tagline],
              ),
      ),
    );
  }
}
