@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A genuine slice of `GET /api/legal/privacy` with `X-Language: ca`, captured
/// from the live service rather than written by hand.
///
/// Kept as the file the server sent, not transcribed into a Dart map. A
/// hand-written fixture agrees with whatever the person writing it believed,
/// which is the assumption most worth checking — and transcribing it also
/// loses the JSON decode step the client actually performs.
///
/// It carries the two section shapes the parser has to survive: one whose
/// `bullets` key is present and one where it is absent entirely.
LegalDocument load() => LegalDocument.fromJsonString(
  File('test/fixtures/legal_privacy_ca.json').readAsStringSync(),
);

void main() {
  test('the parser handles the live payload as it actually arrives', () {
    final document = load();

    expect(document.title, 'Política de privacitat');
    expect(document.intro, isNotEmpty);
    expect(document.footer, isNotEmpty);
    // snake_case, which is what the whole API uses. The camelCase spelling was
    // this client's invention and meant the caption silently never rendered.
    expect(document.lastUpdatedLabel, startsWith('Última actualització'));
    expect(document.sections, hasLength(2));
  });

  test('an int section number survives as a string', () {
    // The server sends `"number": 2`; the badge wants text. Reading it as a
    // String would throw on every real response.
    final sections = load().sections;

    expect(sections.first.number, '2');
    expect(sections.last.number, '1');
  });

  test('a missing bullets key is empty, not null', () {
    // The server omits the key on sections that have none, so the view has to
    // get a list it can iterate rather than something it must null-check.
    final sections = load().sections;

    expect(sections.first.bullets, isNotEmpty);
    expect(sections.last.bullets, isEmpty);
    expect(sections.last.paragraphs, isNotEmpty);
  });

  test('every string arrives as plain text', () {
    final document = load();
    final markup = RegExp(r'<[a-zA-Z/]|\*\*|^#{1,6}\s', multiLine: true);

    for (final text in [
      document.title,
      document.intro,
      document.footer,
      for (final section in document.sections) ...[
        section.title,
        ...section.paragraphs,
        ...section.bullets,
      ],
    ]) {
      expect(markup.hasMatch(text ?? ''), isFalse, reason: text);
    }
  });
}
