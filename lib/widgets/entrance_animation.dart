import 'dart:async';

import 'package:flutter/material.dart';

import '../core/constants/app_dimens.dart';

/// Fades and lifts its child once, on mount — the hero's staggered entrance,
/// where child `i` starts at `80 + i * 90` milliseconds.
class EntranceAnimation extends StatefulWidget {
  const EntranceAnimation({
    super.key,
    required this.child,
    required this.index,
    this.stagger = const Duration(milliseconds: 90),
    this.initialDelay = const Duration(milliseconds: 80),
    this.offset = const Offset(0, 32),
  });

  final Widget child;
  final int index;
  final Duration stagger;
  final Duration initialDelay;
  final Offset offset;

  @override
  State<EntranceAnimation> createState() => _EntranceAnimationState();
}

class _EntranceAnimationState extends State<EntranceAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.heroEntrance,
  );
  late final Animation<double> _progress =
      CurvedAnimation(parent: _controller, curve: AppCurves.easeOutExpo);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(
      widget.initialDelay + widget.stagger * widget.index,
      () {
        if (mounted) _controller.forward();
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progress,
      child: widget.child,
      builder: (context, child) {
        final t = _progress.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(
              widget.offset.dx * (1 - t),
              widget.offset.dy * (1 - t),
            ),
            child: child,
          ),
        );
      },
    );
  }
}
