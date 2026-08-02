/// How a shipped app is labelled — drives the pill colour on project cards.
enum ProjectStatus { live, testflight, region, delivered, research }

/// A store or distribution link. [url] is null for the muted, unclickable
/// badges the site shows for client-only builds.
class StoreLink {
  const StoreLink({
    required this.label,
    required this.icon,
    this.url,
  });

  final String label;
  final String icon;
  final String? url;

  bool get isEnabled => url != null;
}

/// One `.impact-stat` — a green number with a caption.
class ImpactStat {
  const ImpactStat({required this.value, required this.label});

  final String value;
  final String label;
}

/// Challenge / Solution / Architecture column on a featured project card.
class ProjectDetail {
  const ProjectDetail({required this.label, required this.text});

  final String label;
  final String text;
}

/// A project as shown in the featured list and the "all projects" sheet.
class Project {
  const Project({
    required this.name,
    required this.tagline,
    required this.status,
    required this.statusLabel,
    required this.tags,
    required this.links,
    this.shortStatusLabel,
    this.details = const [],
    this.impact = const [],
    this.modalStats = const [],
    this.modalTags = const [],
    this.modalLinks = const [],
    this.isFeatured = false,
  });

  final String name;
  final String tagline;
  final ProjectStatus status;

  /// Full pill text on the featured card, e.g. `LIVE — ANDROID & IOS`.
  final String statusLabel;

  /// Condensed pill text used in the modal grid, e.g. `LIVE`.
  final String? shortStatusLabel;

  final List<String> tags;
  final List<ProjectDetail> details;
  final List<ImpactStat> impact;
  final List<StoreLink> links;

  /// Terse stat strings shown in the modal card instead of [impact].
  final List<String> modalStats;

  /// The modal trims the tag list; falls back to [tags] when unset.
  final List<String> modalTags;

  /// The modal shortens some link labels; falls back to [links] when unset.
  final List<StoreLink> modalLinks;

  /// Featured projects get a full card in the Projects section.
  final bool isFeatured;

  String get modalStatusLabel => shortStatusLabel ?? statusLabel;
  List<String> get tagsForModal => modalTags.isEmpty ? tags : modalTags;
  List<StoreLink> get linksForModal => modalLinks.isEmpty ? links : modalLinks;
}
