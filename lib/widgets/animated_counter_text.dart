import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../core/constants/app_dimens.dart';

/// Counts a stat up from zero when it scrolls into view.
///
/// The label is split into a non-numeric prefix, the number, and a suffix, so
/// `−30%` counts `0% → 30%` while keeping its sign, and `1,500+` keeps both its
/// thousands separator and its plus. (The original site's regex dropped the
/// separator mid-string and rendered `1500,+`; grouping is preserved here.)
class AnimatedCounterText extends StatefulWidget {
  const AnimatedCounterText(
    this.value, {
    super.key,
    required this.style,
    this.duration = AppDurations.countUp,
  });

  final String value;
  final TextStyle style;
  final Duration duration;

  @override
  State<AnimatedCounterText> createState() => _AnimatedCounterTextState();
}

class _AnimatedCounterTextState extends State<AnimatedCounterText>
    with SingleTickerProviderStateMixin {
  static int _instanceCounter = 0;
  static final RegExp _numberPattern = RegExp(r'[\d,]*\d(?:\.\d+)?');

  late final Key _detectorKey =
      ValueKey<String>('counter-${_instanceCounter++}');
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);

  late final String _prefix;
  late final String _suffix;
  late final double? _target;
  late final bool _grouped;
  late final int _decimals;

  bool _started = false;

  @override
  void initState() {
    super.initState();
    final match = _numberPattern.firstMatch(widget.value);
    if (match == null) {
      _prefix = widget.value;
      _suffix = '';
      _target = null;
      _grouped = false;
      _decimals = 0;
      return;
    }

    final raw = match.group(0)!;
    _prefix = widget.value.substring(0, match.start);
    _suffix = widget.value.substring(match.end);
    _grouped = raw.contains(',');
    final plain = raw.replaceAll(',', '');
    _decimals = plain.contains('.') ? plain.split('.').last.length : 0;
    _target = double.tryParse(plain);
  }

  void _onVisibility(VisibilityInfo info) {
    if (_started || !mounted || info.visibleFraction < 0.3) return;
    _started = true;
    _controller.forward();
  }

  String _format(double value) {
    if (_decimals > 0) return value.toStringAsFixed(_decimals);
    final rounded = value.round().toString();
    if (!_grouped) return rounded;

    // Re-insert thousands separators, matching how the source string reads.
    final buffer = StringBuffer();
    for (var i = 0; i < rounded.length; i++) {
      if (i > 0 && (rounded.length - i) % 3 == 0) buffer.write(',');
      buffer.write(rounded[i]);
    }
    return buffer.toString();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_target == null) {
      return Text(widget.value, style: widget.style);
    }

    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: _onVisibility,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          // `1 - (1 - t)^3` — the cubic ease-out the site's `countUp` used.
          final t = _controller.value;
          final eased = 1 - (1 - t) * (1 - t) * (1 - t);
          return Text(
            '$_prefix${_format(eased * _target)}$_suffix',
            style: widget.style,
          );
        },
      ),
    );
  }
}
