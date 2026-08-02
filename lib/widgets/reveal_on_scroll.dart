import 'dart:async';

import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../core/constants/app_dimens.dart';

/// Fades and lifts its child the first time it scrolls into view — the Flutter
/// equivalent of the site's `.reveal` class plus its `IntersectionObserver`.
///
/// [delay] reproduces `.reveal-delay-1…4`; [RevealOnScroll.staggered] gives the
/// per-child cascade the JS applied to grids.
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppDurations.reveal,
    this.offset = const Offset(0, 24),
    this.threshold = 0.12,
    this.scaleFrom = 1,
  });

  /// Convenience for grid children: `RevealOnScroll.staggered(index: i, …)`.
  factory RevealOnScroll.staggered({
    Key? key,
    required int index,
    required Widget child,
    Duration stagger = const Duration(milliseconds: 60),
    Duration duration = const Duration(milliseconds: 600),
    Offset offset = const Offset(0, 20),
    double threshold = 0.08,
  }) =>
      RevealOnScroll(
        key: key,
        delay: stagger * index,
        duration: duration,
        offset: offset,
        threshold: threshold,
        child: child,
      );

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// Starting translation in logical pixels, animated back to zero.
  final Offset offset;

  /// Visible fraction that triggers the reveal — `threshold` on the observer.
  final double threshold;

  /// Starting scale; the contact card enters from `scale(0.97)`.
  final double scaleFrom;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  static int _instanceCounter = 0;

  late final Key _detectorKey = ValueKey<String>('reveal-${_instanceCounter++}');
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: AppCurves.easeOutExpo,
  );

  Timer? _delayTimer;
  bool _triggered = false;

  void _onVisibility(VisibilityInfo info) {
    if (_triggered || !mounted || info.visibleFraction < widget.threshold) {
      return;
    }
    _triggered = true;
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: _onVisibility,
      child: AnimatedBuilder(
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
              child: Transform.scale(
                scale: widget.scaleFrom + (1 - widget.scaleFrom) * t,
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }
}
