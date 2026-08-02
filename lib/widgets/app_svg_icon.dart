import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Draws one of the [AppIcons] SVG strings at [size], tinted with [color].
///
/// The source icons are single-coloured, so a `srcIn` filter is enough to
/// recolour both stroked and filled variants.
class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(
    this.svg, {
    super.key,
    this.size = 18,
    required this.color,
  });

  final String svg;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      svg,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
