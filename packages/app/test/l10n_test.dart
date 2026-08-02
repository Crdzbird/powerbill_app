@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the translation files against the way they actually go wrong.
///
/// `flutter gen-l10n` does not fail on a missing translation — it falls back
/// to the template and writes the gap into `untranslated_messages.json`, which
/// nothing reads. That is how three new screens shipped English-only into
/// eighteen locales without a single red build.
void main() {
  final directory = Directory('lib/presentation/l10n/arb');

  Map<String, Object?> arb(File file) =>
      jsonDecode(file.readAsStringSync()) as Map<String, Object?>;

  /// Message keys only — the `@`-prefixed entries are metadata.
  Set<String> messages(Map<String, Object?> data) =>
      data.keys.where((key) => !key.startsWith('@')).toSet();

  /// The `{name}` slots a message expects.
  Set<String> placeholders(String message) =>
      RegExp(r'\{(\w+)\}').allMatches(message).map((m) => m[1]!).toSet();

  late File template;
  late Map<String, Object?> reference;
  late List<File> translations;

  setUpAll(() {
    expect(
      directory.existsSync(),
      isTrue,
      reason: 'run this from packages/app',
    );
    template = File('${directory.path}/app_en_EN.arb');
    reference = arb(template);
    translations = directory
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.arb') && f.path != template.path)
        .toList();

    expect(translations, isNotEmpty);
    expect(messages(reference), isNotEmpty);
  });

  test('every locale carries every message', () {
    final gaps = <String>[];
    for (final file in translations) {
      final missing = messages(reference).difference(messages(arb(file)));
      if (missing.isNotEmpty) {
        final names = missing.toList()..sort();
        gaps.add('${file.uri.pathSegments.last}: ${names.join(', ')}');
      }
    }

    expect(
      gaps,
      isEmpty,
      reason:
          'These messages fall back to English at runtime:\n${gaps.join('\n')}',
    );
  });

  test('no locale carries a message the template dropped', () {
    // A key only gen-l10n never generates is dead weight that reads as
    // translated work when it is not.
    final strays = <String>[];
    for (final file in translations) {
      final extra = messages(arb(file)).difference(messages(reference));
      if (extra.isNotEmpty) {
        final names = extra.toList()..sort();
        strays.add('${file.uri.pathSegments.last}: ${names.join(', ')}');
      }
    }

    expect(strays, isEmpty, reason: strays.join('\n'));
  });

  test('every translation keeps the placeholders it was given', () {
    // A dropped `{cost}` renders a sentence with a hole in it; an invented
    // one throws at build time. Both are silent until that locale is opened.
    final wrong = <String>[];
    for (final file in translations) {
      final data = arb(file);
      for (final key in messages(reference)) {
        final source = reference[key];
        final translated = data[key];
        if (source is! String || translated is! String) continue;

        final expected = placeholders(source);
        final actual = placeholders(translated);
        if (expected.difference(actual).isNotEmpty ||
            actual.difference(expected).isNotEmpty) {
          wrong.add(
            '${file.uri.pathSegments.last} $key: '
            'has ${actual.toList()..sort()}, '
            'needs ${expected.toList()..sort()}',
          );
        }
      }
    }

    expect(wrong, isEmpty, reason: wrong.join('\n'));
  });

  test('every locale declares which locale it is', () {
    for (final file in translations) {
      final name = file.uri.pathSegments.last;
      expect(
        arb(file)['@@locale'],
        name.replaceAll('app_', '').replaceAll('.arb', ''),
        reason: '$name disagrees with its own filename',
      );
    }
  });

  test('no message is left empty', () {
    // An empty string is worse than an untranslated one: it renders as
    // nothing at all, with no fallback.
    final blanks = <String>[];
    for (final file in translations) {
      final data = arb(file);
      for (final entry in data.entries) {
        if (entry.key.startsWith('@')) continue;
        if (entry.value is String && (entry.value! as String).trim().isEmpty) {
          blanks.add('${file.uri.pathSegments.last}: ${entry.key}');
        }
      }
    }

    expect(blanks, isEmpty, reason: blanks.join('\n'));
  });
}
