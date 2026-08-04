import 'package:flutter/foundation.dart';
import 'package:powerbill_ui/src/legal/legal_json.dart';

/// One numbered section of a legal document.
@immutable
class LegalSection {
  /// Creates a section.
  const LegalSection({
    required this.title,
    this.number,
    this.paragraphs = const [],
    this.bullets = const [],
  });

  /// Tolerant parse: anything missing or of the wrong shape degrades to a
  /// safe default instead of throwing.
  ///
  /// The content comes off the network, and a policy that renders slightly
  /// wrong is far better than one that crashes the screen someone opened to
  /// find out what happens to their data.
  factory LegalSection.fromJson(Map<Object?, Object?> json) => LegalSection(
    title: legalString(json['title']) ?? '',
    number: json['number']?.toString(),
    paragraphs: legalStringList(json['paragraphs']),
    bullets: legalStringList(json['bullets']),
  );

  /// Section heading.
  final String title;

  /// Badge shown before the title, e.g. `'1'`. Null hides it.
  final String? number;

  /// Body paragraphs, in order.
  final List<String> paragraphs;

  /// Bullet points shown after the paragraphs.
  final List<String> bullets;
}
