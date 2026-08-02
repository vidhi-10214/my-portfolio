import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Paints text with the hero headline's sliding indigo gradient — the site's
/// `.accent-word` shimmer, a 4s ease-in-out loop over a 200%-wide gradient.
class ShimmerText extends StatefulWidget {
  const ShimmerText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  State<ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<ShimmerText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    // `linear-gradient(120deg, #818CF8, #C4B5FD 40%, #818CF8 60%, #A5B4FC)`.
    final colors = [
      palette.accent,
      const Color(0xFFC4B5FD),
      palette.accent,
      palette.accent2,
    ];

    return AnimatedBuilder(
      animation: _controller,
      child: Text(widget.text, style: widget.style),
      builder: (context, child) {
        final shift = Curves.easeInOut.transform(_controller.value);
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            colors: colors,
            stops: const [0, 0.4, 0.6, 1],
            // The gradient is twice the text width and slides across it.
            begin: Alignment(-1 - shift, -0.5),
            end: Alignment(1 - shift, 0.5),
          ).createShader(bounds),
          child: child,
        );
      },
    );
  }
}
