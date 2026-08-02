/// The site's inline SVG icon set, copied path-for-path so the Flutter build
/// draws identical glyphs.
///
/// Every icon is single-coloured, so widgets tint them with a `ColorFilter`
/// rather than relying on `currentColor` resolution.
abstract final class AppIcons {
  static const String _strokeHead =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" '
      'stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" '
      'stroke-width="';

  static String _stroke(String paths, {double width = 1.6}) =>
      '$_strokeHead$width">$paths</svg>';

  static String _fill(String paths) =>
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
      'fill="currentColor">$paths</svg>';

  // ── Theme toggle ──────────────────────────────────────────────────────────
  static final String moon =
      _stroke('<path d="M21 12.79A9 9 0 1111.21 3 7 7 0 0021 12.79z"/>',
          width: 1.8);

  static final String sun = _stroke(
    '<circle cx="12" cy="12" r="4"/>'
    '<path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41'
    'M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"/>',
    width: 1.8,
  );

  static final String menu =
      _stroke('<path d="M3 7h18M3 12h18M3 17h18"/>', width: 1.8);

  static final String close =
      _stroke('<path d="M18 6L6 18M6 6l12 12"/>', width: 2);

  static final String arrowRight =
      _stroke('<path d="M5 12h14M12 5l7 7-7 7"/>', width: 2);

  /// The "this goes somewhere" glyph on milestone cards.
  static final String arrowUpRight =
      _stroke('<path d="M7 17L17 7M8 7h9v9"/>', width: 1.8);

  // ── Shared glyphs ─────────────────────────────────────────────────────────
  static final String clock =
      _stroke('<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>');

  static final String phone = _stroke(
      '<rect x="5" y="2" width="14" height="20" rx="2"/><path d="M9 18h6"/>');

  static final String layers = _stroke(
      '<path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"/>');

  static final String users = _stroke(
    '<path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/>'
    '<circle cx="9" cy="7" r="4"/>'
    '<path d="M23 21v-2a4 4 0 00-3-3.87M16 3.13a4 4 0 010 7.75"/>',
  );

  static final String aperture = _stroke(
      '<path d="M12 3v4M12 17v4M3 12h4M17 12h4"/><circle cx="12" cy="12" r="4"/>');

  static final String chat = _stroke(
      '<path d="M21 15a2 2 0 01-2 2H7l-4 4V5a2 2 0 012-2h14a2 2 0 012 2z"/>');

  static final String chartLine =
      _stroke('<path d="M4 4v16h16M8 16l3-4 3 3 4-6"/>');

  static final String idCard = _stroke(
    '<rect x="3" y="3" width="18" height="18" rx="3"/>'
    '<circle cx="9" cy="10" r="2"/>'
    '<path d="M14 9h4M14 13h4M7 17h10"/>',
  );

  /// Used for the machine-learning project's badge — a die with pins.
  static final String cpu = _stroke(
    '<rect x="5" y="5" width="14" height="14" rx="2"/>'
    '<rect x="9" y="9" width="6" height="6" rx="1"/>'
    '<path d="M9 2v3M15 2v3M9 19v3M15 19v3M2 9h3M2 15h3M19 9h3M19 15h3"/>',
  );

  static final String globe = _stroke(
    '<circle cx="12" cy="12" r="10"/>'
    '<path d="M2 12h20M12 2a15 15 0 010 20M12 2a15 15 0 000 20"/>',
    width: 1.8,
  );

  // ── Engineering excellence cards ──────────────────────────────────────────
  static final String layersSplit = _stroke(
      '<rect x="3" y="4" width="18" height="6" rx="1"/>'
      '<rect x="3" y="14" width="18" height="6" rx="1"/>');

  static final String crosshair =
      _stroke('<path d="M12 2v6M12 16v6M2 12h6M16 12h6"/>');

  static final String repository = _stroke(
      '<rect x="4" y="4" width="16" height="16" rx="2"/><path d="M9 9h6v6H9z"/>');

  static final String gear = _stroke(
    '<circle cx="12" cy="12" r="3"/>'
    '<path d="M12 1v4M12 19v4M4.2 4.2l2.8 2.8M17 17l2.8 2.8M1 12h4M19 12h4'
    'M4.2 19.8L7 17M17 7l2.8-2.8"/>',
  );

  static final String checkSquare = _stroke(
    '<path d="M9 11l3 3L22 4"/>'
    '<path d="M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11"/>',
  );

  static final String bolt = _stroke('<path d="M13 2L3 14h7l-1 8 11-13h-7z"/>');

  static final String chevronsRight =
      _stroke('<path d="M4 17l6-6-6-6M12 19h8"/>');

  // ── Achievements ──────────────────────────────────────────────────────────
  static final String star = _stroke(
      '<path d="M12 2l2.4 6.6L21 9l-5 4.4L17.4 21 12 17.3 6.6 21 8 13.4 3 9l6.6-.4z"/>');

  static final String squareInSquare = _stroke(
      '<rect x="3" y="3" width="18" height="18" rx="3"/><path d="M9 9h6v6H9z"/>');

  static final String target = _stroke(
      '<circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="3"/>');

  static final String face = _stroke(
    '<rect x="3" y="3" width="18" height="18" rx="3"/>'
    '<path d="M9 9h.01M15 9h.01M9 15c.6.7 1.8 1 3 1s2.4-.3 3-1"/>',
  );

  static final String trendUp =
      _stroke('<path d="M3 17l6-6 4 4 8-8"/><path d="M21 7v6h-6"/>');

  // ── Store badges ──────────────────────────────────────────────────────────
  static final String playStore = _fill(
    '<path d="M3.18 23.76a2.4 2.4 0 01-.74-1.82V2.06C2.44 1.3 2.69.7 3.18.24'
    'L3.3.13l11.84 11.84v.18L3.3 23.87z"/>'
    '<path d="M18.96 16.81l-3.94-3.94v-.18l3.94-3.94.09.05 4.67 2.65c1.33.76 '
    '1.33 2 0 2.76l-4.67 2.65-.09.05-.09-.05z"/>'
    '<path d="M19.05 16.76L15.14 12.8 3.18 24.76a1.54 1.54 0 001.97-.05l13.9-7.95"/>'
    '<path d="M19.05 7.24L5.15.29A1.54 1.54 0 003.18.24L15.14 11.2l3.91-3.96z"/>',
  );

  static final String appStore = _fill(
    '<path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79'
    '-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39'
    'c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91'
    '.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 '
    '4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 '
    '2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z"/>',
  );
}
