# Ankita Saxena — Portfolio (Flutter)

A Flutter rebuild of [ankita-portfolio-sigma.vercel.app](https://ankita-portfolio-sigma.vercel.app/),
written from scratch against the original's markup and stylesheet — no WebView,
no HTML-to-Flutter conversion. Every colour, size, easing curve and animation is
transcribed from the source CSS/JS into idiomatic Flutter widgets.

Runs on **Web, Android, iOS and macOS** from the same source.

## Running it

```bash
flutter pub get
flutter run -d chrome     # or: -d macos, -d <device>
flutter build web
```

Requires the Flutter stable channel (Dart SDK ^3.11).

## Project layout

```
lib/
├── core/
│   ├── constants/      app_assets, app_dimens (+ durations & curves), app_icons
│   ├── responsive/     breakpoints lifted from the stylesheet's media queries
│   ├── theme/          AppColors (AppPalette), AppTextStyles, AppTheme, ThemeController
│   └── utils/          section navigation, link launching, résumé download, URL fragment
├── models/             project, content_models (metrics, timeline, stack, …)
├── data/               portfolio_data.dart — every string and link on the page
├── widgets/            reusable pieces (buttons, cards, chips, reveal, counters, …)
├── sections/           one file per page section, in document order
├── screens/            home_screen.dart — assembles the scrolling page
├── routing/            app_router.dart — resolves `#anchor` deep links
└── main.dart
```

Sections are presentational only; all copy lives in `data/portfolio_data.dart`,
and all styling flows from `core/theme`. No colour or font size is hardcoded in a
widget.

### Theming

`AppPalette` is a `ThemeExtension` holding both the dark and light token sets
from the original's `:root` / `html[data-theme="light"]` blocks. Widgets read it
through `context.palette`, so nothing needs to know which mode is active. The
choice persists via `shared_preferences`, replacing the site's `localStorage`.
Dark is the default, as on the web.

### Responsiveness

`core/responsive/breakpoints.dart` carries the stylesheet's exact thresholds
(420 / 540 / 560 / 600 / 760 / 860 / 900 / 980 px) rather than invented ones, so
each grid collapses at the same width it does on the web. `Responsive.pick`
selects a column count per breakpoint; `ResponsivePadding` reproduces `.wrap`
(1180 px max width, 32 px gutter).

### Animations

Each effect maps to a specific piece of the original:

| Original | Flutter |
| --- | --- |
| `.reveal` + `IntersectionObserver` | `RevealOnScroll` (`visibility_detector`) |
| Hero staggered entrance | `EntranceAnimation` (90 ms steps) |
| Grid stagger (`staggerReveal`) | `RevealOnScroll.staggered` |
| `countUp()` stat animation | `AnimatedCounterText` |
| `addMagnetic()` on metric cards | `MagneticHover` |
| `.accent-word` shimmer | `ShimmerText` (`ShaderMask`) |
| `cursorGlow()` | `CursorGlow` (pointer devices only) |
| `scrollProgress()` bar | `ScrollProgressBar` |
| `heroParallax()` | radial-gradient offset driven by scroll |
| `pulse-ring`, `photo-float`, `card-entrance-glow` | looping `AnimationController`s |
| CSS `:hover` | `HoverBuilder` / `MouseRegion` |

`cubic-bezier(.16, 1, .3, 1)` — the site's signature easing — is
`AppCurves.easeOutExpo`.

### Navigation

`SectionNavigator` owns the page `ScrollController`, resolves anchor scrolling,
tracks the active section, and feeds the progress bar. Nav clicks animate;
`/#projects`-style deep links jump straight to the target, the way a browser
handles an anchor on first load.

## Assets

Fonts are bundled rather than fetched at runtime, so type is identical offline
and on first paint:

```
assets/
├── fonts/       Inter (400–800), JetBrains Mono (400–600)
├── images/      profile.jpg              — extracted from the page's inline base64
└── documents/   Ankita_Saxena_Resume.pdf — extracted from the page's inline base64
```

Icons are the original inline SVGs, kept path-for-path in
`core/constants/app_icons.dart` and rendered with `flutter_svg`, so the glyphs
match exactly rather than being approximated by an icon font.

## Dependencies

Kept deliberately small; each earns its place:

| Package | Why |
| --- | --- |
| `flutter_svg` | renders the original icon set 1:1 |
| `visibility_detector` | replaces `IntersectionObserver` for scroll reveals |
| `url_launcher` | store links, `mailto:`, opening the résumé natively |
| `shared_preferences` | persists the theme choice |
| `path_provider` | writes the résumé to disk on native platforms |
| `web` | triggers a real browser download for the résumé |

## Deviations from the original

Two, both deliberate:

1. **Stat counters.** The site's `countUp()` strips non-digits with a regex that
   also removes the thousands separator, so `1,500+` renders as `1500,+` and
   `+40%` as `40+%` once the animation finishes. `AnimatedCounterText` keeps the
   prefix, grouping and suffix in place, so it reads `1,500+` and `+40%`.
2. **Additions requested on top of the original:** active-section highlighting in
   the navbar and a mobile drawer (the site simply hides its links below 860 px).
   Both are styled from the existing tokens.

Everything else — including the "View all 7 projects" button sitting inside the
last project card, which is how the source markup nests it — is reproduced as-is.

## Tests

```bash
flutter analyze
flutter test
```

`test/widget_test.dart` renders the app at desktop size and asserts the hero
content and the dark default.
