@TestOn('vm')
library;

import 'package:app/presentation/settings/cubit/onesignal/suppressed_topics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import '../helpers/repository_harness.dart';

/// The catalogue exactly as the live service answers it, in Catalan.
const catalogue = [
  {
    'name': 'lowest_fare',
    'description': "Ha començat l'hora més barata del dia",
  },
  {
    'name': 'cheapest_window',
    'description': 'El bloc de diverses hores més barat que ve',
  },
  {'name': 'price_spike', 'description': 'El preu puja molt la propera hora'},
];

void main() {
  group('the topic catalogue', () {
    test('is read from the server, names and descriptions intact', () async {
      final harness = RepositoryHarness({
        '/api/subscriptions/topics': (200, envelope(catalogue)),
      });
      addTearDown(harness.close);

      final (error, topics) = await harness.repository.topics();

      expect(error, isNull);
      // The name is an identifier that travels back out untouched; the
      // description is the only user-facing text the endpoint sends.
      expect(topics!.map((t) => t.name), [
        'lowest_fare',
        'cheapest_window',
        'price_spike',
      ]);
      expect(topics.first.description, "Ha començat l'hora més barata del dia");
    });

    test('drops an entry with no name', () async {
      // A row that cannot be subscribed to is not a switch, whatever text it
      // carries.
      final harness = RepositoryHarness({
        '/api/subscriptions/topics': (
          200,
          envelope([
            {'name': '', 'description': 'orphaned'},
            ...catalogue,
          ]),
        ),
      });
      addTearDown(harness.close);

      final (_, topics) = await harness.repository.topics();

      expect(topics, hasLength(3));
      expect(topics!.map((t) => t.name), isNot(contains('')));
    });

    test('carries a name this build has never heard of', () async {
      // The whole point of enumerating: a topic added server-side reaches the
      // switches without an app release. The old enum turned an unknown name
      // into null and dropped it on the floor.
      final harness = RepositoryHarness({
        '/api/subscriptions/topics': (
          200,
          envelope([
            {'name': 'solar_surplus', 'description': 'Something new'},
          ]),
        ),
      });
      addTearDown(harness.close);

      final (_, topics) = await harness.repository.topics();

      expect(topics!.single.name, 'solar_surplus');
    });

    test('is requested in the app language', () async {
      ApiLanguage.tag = 'ca';
      addTearDown(() => ApiLanguage.tag = null);
      final harness = RepositoryHarness({
        '/api/subscriptions/topics': (200, envelope(catalogue)),
      });
      addTearDown(harness.close);

      await harness.repository.topics();

      expect(harness.adapter.sentHeaders.single['X-Language'], 'ca');
    });
  });

  group('a subscription', () {
    test('reads the response object, not just an array', () {
      // The response sends `topics` as an object keyed by name; the request
      // sends an array. Reading only the array meant a subscribed device
      // loaded as subscribed to nothing.
      final subscription = Subscription.fromMap(const {
        'device_token': 'abc',
        'topics': {'lowest_fare': true, 'price_spike': false},
      });

      expect(subscription.has('lowest_fare'), isTrue);
      expect(subscription.has('price_spike'), isFalse);
    });

    test('still reads the array form', () {
      final subscription = Subscription.fromMap(const {
        'device_token': 'abc',
        'topics': ['lowest_fare'],
      });

      expect(subscription.topics, {'lowest_fare'});
    });

    test('sends the names back verbatim', () {
      const subscription = Subscription(
        deviceToken: 'abc',
        topics: {'cheapest_window'},
      );

      // Verbatim matters: `window` was this app's own spelling and the server
      // accepts `cheapest_window`. Nothing may translate between them.
      expect(subscription.toMap['topics'], ['cheapest_window']);
    });
  });

  group('suppressed topics', () {
    test('are the two the backend advertises but never sends', () {
      // A denylist, not an allowlist: anything the backend adds still
      // reaches the switches on its own.
      expect(suppressedTopics, {'cheapest_window', 'price_spike'});
      expect(suppressedTopics, isNot(contains('lowest_fare')));
    });

    test('leave an unknown new topic alone', () {
      // The property the denylist exists to preserve — an allowlist would
      // have frozen the list again.
      expect(suppressedTopics.contains('solar_surplus'), isFalse);
    });
  });
}
