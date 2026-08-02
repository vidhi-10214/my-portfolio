import 'package:flutter/material.dart';

import '../constants/app_dimens.dart';

/// The anchors the nav links target — `#projects`, `#ai`, `#experience`,
/// `#stack`, `#contact` on the original site.
enum SectionId { hero, projects, ai, experience, stack, contact }

/// Owns the page's [ScrollController], resolves anchor scrolling, and tracks
/// which section is currently under the navbar.
///
/// This replaces three separate pieces of the web build: `scroll-behavior:
/// smooth` on `html`, the `#anchor` jump targets, and the scroll-progress bar.
class SectionNavigator extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();
  final Map<SectionId, GlobalKey> _keys = {
    for (final id in SectionId.values) id: GlobalKey(),
  };

  SectionId _active = SectionId.hero;
  double _progress = 0;
  double _offset = 0;

  SectionId get active => _active;

  /// 0…1 fraction of the page scrolled, driving the top progress bar.
  double get progress => _progress;

  /// Current pixel offset — the navbar uses it for its `.scrolled` state and
  /// the hero for its background parallax.
  double get offset => _offset;

  bool get isScrolled => _offset > 10;

  GlobalKey keyFor(SectionId id) => _keys[id]!;

  void attach() => scrollController.addListener(_onScroll);

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;
    _offset = position.pixels;

    final max = position.maxScrollExtent;
    _progress = max <= 0 ? 0 : (position.pixels / max).clamp(0.0, 1.0);

    _active = _resolveActiveSection();

    // Progress and offset change on every scroll frame, so this notifies
    // unconditionally; the listeners are small subtrees driven by
    // `AnimatedBuilder`, not the whole page.
    notifyListeners();
  }

  /// The last section whose top edge has passed just under the navbar.
  SectionId _resolveActiveSection() {
    // A section counts as active once its top crosses this line, which sits a
    // little below the navbar so a heading is clearly visible before the link
    // lights up.
    const activationLine = AppDimens.navHeight + 40;
    var result = SectionId.hero;

    for (final id in SectionId.values) {
      final top = _topOf(id);
      if (top != null && top <= activationLine) result = id;
    }
    return result;
  }

  double? _topOf(SectionId id) {
    final context = _keys[id]!.currentContext;
    if (context == null) return null;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero).dy;
  }

  /// Brings a section under the navbar.
  ///
  /// Nav clicks animate; a deep link opens with [animate] false so the page
  /// lands on the target immediately, the way a browser handles `#anchor` on
  /// first load.
  Future<void> scrollTo(SectionId id, {bool animate = true}) async {
    final context = _keys[id]!.currentContext;
    if (context == null || !scrollController.hasClients) return;

    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;

    // `localToGlobal` is viewport-relative, so adding the current offset gives
    // the section's absolute position in the scrollable.
    final target = box.localToGlobal(Offset.zero).dy +
        scrollController.offset -
        // The hero sits behind the transparent navbar, so it scrolls to 0.
        (id == SectionId.hero ? 0 : AppDimens.navHeight);

    final offset = target.clamp(0.0, scrollController.position.maxScrollExtent);
    if (!animate) {
      scrollController.jumpTo(offset);
      return;
    }
    await scrollController.animateTo(
      offset,
      duration: AppDurations.scrollTo,
      curve: AppCurves.easeOutExpo,
    );
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }
}
