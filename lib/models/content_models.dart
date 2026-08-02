import 'package:flutter/material.dart';

import '../core/utils/section_navigator.dart';

/// A card in the "Snapshot" metric strip.
class Metric {
  const Metric({
    required this.icon,
    required this.value,
    required this.label,
  });

  final String icon;
  final String value;
  final String label;
}

/// A run of text where some spans are emphasised — the site's `<strong>`
/// inside paragraphs and timeline bullets.
class RichLine {
  const RichLine(this.spans);

  /// A line with no emphasis.
  factory RichLine.plain(String text) => RichLine([TextSpanPart(text)]);

  /// A bold lead-in followed by plain text — the shape of every
  /// `<li><strong>…</strong> …</li>` in the experience timeline.
  factory RichLine.lead(String bold, String rest) =>
      RichLine([TextSpanPart(bold, bold: true), TextSpanPart(rest)]);

  final List<TextSpanPart> spans;
}

class TextSpanPart {
  const TextSpanPart(this.text, {this.bold = false, this.link});

  final String text;
  final bool bold;

  /// Set for inline anchors, e.g. "View on Play Store".
  final String? link;
}

/// One dot on the About section's vertical rail.
class RailEntry {
  const RailEntry({
    required this.year,
    required this.title,
    required this.subtitle,
  });

  final String year;
  final String title;
  final String subtitle;
}

/// A feature row in the AI Engineering section.
class AiFeature {
  const AiFeature({
    required this.icon,
    required this.title,
    required this.description,
  });

  final String icon;
  final String title;
  final String description;
}

/// One of the eight "Engineering beyond UI" cards.
class Capability {
  const Capability({
    required this.icon,
    required this.title,
    required this.description,
  });

  final String icon;
  final String title;
  final String description;
}

/// A column of the Clean Architecture diagram.
class ArchLayer {
  const ArchLayer({
    required this.label,
    required this.name,
    required this.description,
    required this.items,
    required this.accent,
    this.isCore = false,
  });

  final String label;
  final String name;
  final String description;
  final List<String> items;

  /// Null means "use the theme's border/secondary colours" — the mid layer's
  /// dot and label are deliberately neutral on the original.
  final Color? accent;
  final bool isCore;
}

/// A role in the experience timeline.
class ExperienceEntry {
  const ExperienceEntry({
    required this.role,
    required this.period,
    required this.company,
    required this.points,
  });

  final String role;
  final String period;
  final String company;
  final List<RichLine> points;
}

/// A column in the tech stack grid.
class TechCluster {
  const TechCluster({required this.title, required this.items});

  final String title;
  final List<String> items;
}

/// An achievement card. [linkLabel]/[linkUrl] render the inline anchor.
class Achievement {
  const Achievement({
    required this.icon,
    required this.title,
    required this.description,
    this.linkLabel,
    this.linkUrl,
    this.targetSection,
  });

  final String icon;
  final String title;
  final String description;
  final String? linkLabel;
  final String? linkUrl;

  /// Where tapping the card lands when it has no external [linkUrl] — every
  /// milestone points at the work that earned it, so no card is a dead end.
  final SectionId? targetSection;
}

/// A number + caption pair inside an education card's footer.
class EducationMeta {
  const EducationMeta({
    required this.value,
    required this.label,
    this.isDate = false,
  });

  final String value;
  final String label;

  /// Date values use the sans face; scores use the mono face.
  final bool isDate;
}

class Education {
  const Education({
    required this.degree,
    required this.school,
    required this.meta,
  });

  final String degree;
  final String school;
  final List<EducationMeta> meta;
}

/// A row in the AI chatbot pipeline diagram.
class PipelineNode {
  const PipelineNode(this.text, {this.isAccent = false});

  final String text;
  final bool isAccent;
}

/// A syntax-highlighted token in the hero code card.
enum CodeTokenType { plain, keyword, string, comment, function }

class CodeToken {
  const CodeToken(this.text, [this.type = CodeTokenType.plain]);

  final String text;
  final CodeTokenType type;
}
