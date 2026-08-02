import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/utils/link_launcher.dart';
import '../models/content_models.dart';

/// Renders a [RichLine], giving `bold` spans the site's `<strong>` treatment
/// (600 weight in `--text-primary`) and turning `link` spans into anchors.
class RichParagraph extends StatefulWidget {
  const RichParagraph(
    this.line, {
    super.key,
    required this.style,
    this.strongColor,
  });

  final RichLine line;
  final TextStyle style;
  final Color? strongColor;

  @override
  State<RichParagraph> createState() => _RichParagraphState();
}

class _RichParagraphState extends State<RichParagraph> {
  final List<TapGestureRecognizer> _recognizers = [];

  @override
  void dispose() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();

    return Text.rich(
      TextSpan(
        children: [
          for (final part in widget.line.spans)
            if (part.link != null)
              TextSpan(
                text: part.text,
                style: widget.style.copyWith(
                  color: palette.accent,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                  decorationColor: palette.accent,
                ),
                recognizer: _linkRecognizer(part.link!),
              )
            else
              TextSpan(
                text: part.text,
                style: part.bold
                    ? widget.style.copyWith(
                        fontWeight: FontWeight.w600,
                        color: widget.strongColor ?? palette.textPrimary,
                      )
                    : widget.style,
              ),
        ],
      ),
    );
  }

  TapGestureRecognizer _linkRecognizer(String url) {
    final recognizer = TapGestureRecognizer()
      ..onTap = () => LinkLauncher.open(url);
    _recognizers.add(recognizer);
    return recognizer;
  }
}
