import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Builds the Material 3 themes from [AppPalette].
abstract final class AppTheme {
  static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);
  static ThemeData get light => _build(AppPalette.light, Brightness.light);

  static ThemeData _build(AppPalette palette, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: palette.accent,
      brightness: brightness,
      surface: palette.bg,
      primary: palette.accent,
      onSurface: palette.textPrimary,
      outline: palette.border,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: palette.bg,
      fontFamily: AppFonts.sans,
      extensions: <ThemeExtension<dynamic>>[palette],
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: palette.accent,
      ),
      // The site draws its own dividers and hover states, so strip the
      // defaults that would otherwise double up.
      splashFactory: InkRipple.splashFactory,
      dividerTheme: DividerThemeData(
        color: palette.border,
        thickness: 1,
        space: 1,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thickness: const WidgetStatePropertyAll(10),
        radius: const Radius.circular(5),
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.hovered)
              ? palette.accent
              : palette.border,
        ),
        trackColor: WidgetStatePropertyAll(palette.surface),
      ),
      textTheme: Typography.material2021(colorScheme: scheme)
          .black
          .apply(
            fontFamily: AppFonts.sans,
            bodyColor: palette.textPrimary,
            displayColor: palette.textPrimary,
          ),
    );
  }
}

/// Sugar for reaching the palette: `context.palette.accent`.
extension PaletteContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
