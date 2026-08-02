import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/utils/section_navigator.dart';

/// The 2px gradient bar pinned to the top of the window, tracking read
/// progress — the site's `scrollProgress()` overlay.
class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({super.key, required this.navigator});

  final SectionNavigator navigator;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedBuilder(
      animation: navigator,
      builder: (context, _) => FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: navigator.progress,
        child: Container(
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [palette.accent, palette.accent2],
            ),
            boxShadow: [
              BoxShadow(
                color: palette.accent.withValues(alpha: 0.6),
                blurRadius: 8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A soft indigo halo that trails the pointer on devices that have one —
/// the site's `cursorGlow()`, which it skipped on touch.
class CursorGlow extends StatefulWidget {
  const CursorGlow({super.key, required this.child});

  final Widget child;

  @override
  State<CursorGlow> createState() => _CursorGlowState();
}

class _CursorGlowState extends State<CursorGlow> {
  Offset? _position;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    // Touch-primary devices have no pointer to follow.
    final hasPointer = switch (Theme.of(context).platform) {
      TargetPlatform.android || TargetPlatform.iOS => false,
      _ => true,
    };
    if (!hasPointer) return widget.child;

    return MouseRegion(
      opaque: false,
      onHover: (event) => setState(() => _position = event.position),
      onExit: (_) => setState(() => _position = null),
      child: Stack(
        children: [
          widget.child,
          if (_position != null)
            Positioned(
              left: _position!.dx - 190,
              top: _position!.dy - 190,
              child: IgnorePointer(
                child: Container(
                  width: 380,
                  height: 380,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        palette.accent.withValues(alpha: 0.06),
                        palette.accent.withValues(alpha: 0),
                      ],
                      stops: const [0, 0.7],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
