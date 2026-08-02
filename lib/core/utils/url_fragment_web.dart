import 'package:web/web.dart' as web;

/// Reads the `#anchor` from the address bar so `/#projects` opens scrolled to
/// that section, exactly as the original page's anchor links did.
String? readUrlFragment() {
  final hash = web.window.location.hash;
  if (hash.isEmpty) return null;
  return hash.startsWith('#') ? hash.substring(1) : hash;
}
