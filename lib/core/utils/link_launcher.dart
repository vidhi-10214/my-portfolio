import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens external URLs and `mailto:` links.
abstract final class LinkLauncher {
  static Future<void> open(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(
        uri,
        // `_blank` matches the site's `target="_blank"` on store and social
        // links; native platforms ignore the hint and use the system handler.
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
    } catch (error) {
      debugPrint('Could not open $url: $error');
    }
  }
}
