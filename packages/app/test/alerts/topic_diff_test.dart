import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_topics.dart';
import 'package:app/models/alerts/topic_diff.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('the diff', () {
    test('subscribes what is new and unsubscribes what went', () {
      const diff = TopicDiff(synced: {'a', 'b'}, desired: {'b', 'c'});
      expect(diff.subscribe, {'c'});
      expect(diff.unsubscribe, {'a'});
      expect(diff.isEmpty, isFalse);
    });

    test('is empty when nothing changed', () {
      expect(const TopicDiff(synced: {'a'}, desired: {'a'}).isEmpty, isTrue);
    });

    test('a language change swaps every topic', () {
      final before = AlertTopics.desired(
        enabled: {AlertKind.cheapestHour},
        series: 'ree_pvpc',
        language: 'es',
      );
      final after = AlertTopics.desired(
        enabled: {AlertKind.cheapestHour},
        series: 'ree_pvpc',
        language: 'ca',
      );
      final diff = TopicDiff(synced: before, desired: after);
      expect(diff.unsubscribe, {'alerts.cheapest_hour.ree_pvpc.es'});
      expect(diff.subscribe, {'alerts.cheapest_hour.ree_pvpc.ca'});
    });
  });
}
