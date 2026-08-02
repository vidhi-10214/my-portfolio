import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';

/// Nudges its child toward the pointer and lifts it slightly, reproducing the
/// site's `addMagnetic()` effect on the snapshot metric cards.
class MagneticHover extends StatefulWidget {
  const MagneticHover({
    super.key,
    required this.child,
    this.strength = 0.15,
    this.lift = 6,
  });

  final Widget child;

  /// Fraction of the pointer's distance from centre that the card follows.
  final double strength;

  /// Extra upward translation applied while hovered.
  final double lift;

  @override
  State<MagneticHover> createState() => _MagneticHoverState();
}

class _MagneticHoverState extends State<MagneticHover> {
  Offset _translation = Offset.zero;
  bool _hovered = false;

  void _onHover(PointerEvent event) {
    // Read the laid-out size directly; a LayoutBuilder here would break any
    // ancestor that needs intrinsic dimensions, such as the metric grid's row.
    final size = context.size;
    if (size == null) return;

    final dx = event.localPosition.dx - size.width / 2;
    final dy = event.localPosition.dy - size.height / 2;
    setState(() {
      _hovered = true;
      _translation = Offset(
        dx * widget.strength,
        dy * widget.strength - widget.lift,
      );
    });
  }

  void _reset() {
    if (!_hovered && _translation == Offset.zero) return;
    setState(() {
      _hovered = false;
      _translation = Offset.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: _onHover,
      onExit: (_) => _reset(),
      child: AnimatedContainer(
        // Snappy while tracking the pointer, slower on the way back — the
        // same asymmetry the original used.
        duration: _hovered
            ? const Duration(milliseconds: 150)
            : const Duration(milliseconds: 500),
        curve: AppCurves.easeOutExpo,
        transform:
            Matrix4.translationValues(_translation.dx, _translation.dy, 0),
        child: widget.child,
      ),
    );
  }
}
