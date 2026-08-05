import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:powerbill_ui/src/legal/legal_json.dart';
import 'package:powerbill_ui/src/legal/legal_section.dart';

/// A legal document — the privacy policy, and whatever else follows it.
///
/// Deliberately plain text rather than HTML. The design-system component this
/// is modelled on carries `bodyHtml` and renders it with an HTML widget, which
/// is the right call when a CMS owns the content. Here it would mean adding an
/// HTML parser to the app for one screen, and handing the server a way to
/// inject arbitrary markup into it. Paragraphs and bullets cover a privacy
/// policy, and there is nothing to sanitise.
@immutable
class LegalDocument {
  /// Creates a document.
  LegalDocument({
    List<LegalSection> sections = const [],
    this.intro,
    this.footer,
    this.lastUpdatedLabel,
    this.title,
  }) : sections = List.unmodifiable(sections);

  /// Parses the canonical shape, skipping anything malformed.
  factory LegalDocument.fromJson(Map<Object?, Object?> json) {
    final raw = json['sections'];
    return LegalDocument(
      title: legalString(json['title']),
      intro: legalString(json['intro']),
      footer: legalString(json['footer']),
      // snake_case is what the server sends, everywhere in this API. The
      // camelCase spelling was this client's invention, and reading only that
      // meant the caption silently never rendered against the real endpoint.
      lastUpdatedLabel:
          legalString(json['last_updated_label']) ??
          legalString(json['lastUpdatedLabel']),
      sections: [
        if (raw is List)
          for (final entry in raw)
            if (entry is Map) LegalSection.fromJson(entry),
      ],
    );
  }

  /// Decodes [source] as JSON. Invalid JSON yields an empty document rather
  /// than an exception, which the view renders as its error state.
  factory LegalDocument.fromJsonString(String source) {
    Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException {
      decoded = null;
    }
    return decoded is Map ? LegalDocument.fromJson(decoded) : LegalDocument();
  }

  /// The document's own title, when it carries one.
  final String? title;

  /// Lead paragraph above the first section.
  final String? intro;

  /// Trailing paragraph below the last section.
  final String? footer;

  /// "Last updated" caption, already formatted by whoever wrote the policy.
  final String? lastUpdatedLabel;

  /// The sections, in order.
  final List<LegalSection> sections;

  /// Whether there is nothing worth rendering.
  bool get isEmpty =>
      sections.isEmpty && (intro ?? '').isEmpty && (footer ?? '').isEmpty;
}
