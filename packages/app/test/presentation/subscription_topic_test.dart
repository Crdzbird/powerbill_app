@TestOn('vm')
library;

import 'package:app/models/extensions/subscription_topic_extension.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  test('every topic has something to say for itself', () {
    // The settings screen walks the enum, so a topic with no words is a blank
    // switch nobody can interpret.
    for (final topic in SubscriptionTopic.values) {
      expect(topic.title(l10n), isNotEmpty, reason: topic.name);
      expect(topic.description(l10n), isNotEmpty, reason: topic.name);
    }
  });

  test('no two topics read the same', () {
    final titles = SubscriptionTopic.values.map((t) => t.title(l10n)).toList();
    expect(
      titles.toSet(),
      hasLength(titles.length),
      reason: 'two switches with one label cannot be told apart',
    );
  });

  test('the wire values are unique and none is empty', () {
    // These go into the `topics` array verbatim. A duplicate would make two
    // switches the same subscription; an empty one would send garbage.
    final wires = SubscriptionTopic.values.map((t) => t.wire).toList();
    expect(wires.toSet(), hasLength(wires.length));
    for (final wire in wires) {
      expect(wire, isNotEmpty);
    }
  });

  test('every wire value round-trips', () {
    for (final topic in SubscriptionTopic.values) {
      expect(SubscriptionTopic.fromWire(topic.wire), topic);
    }
  });

  test('a topic this build does not know reads as null, not as a crash', () {
    // The backend can add topics ahead of the app. An unknown one must be
    // ignored rather than take the settings screen down.
    expect(SubscriptionTopic.fromWire('something_new'), isNull);
    expect(SubscriptionTopic.fromWire(null), isNull);
  });
}
