@TestOn('vm')
library;

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import '../helpers/repository_harness.dart';

/// One priced interval as the API now sends it: canonical value plus the
/// display twin rendered for whatever `X-Language` asked for.
Map<String, Object?> row({
  required String amount,
  required String label,
}) => {
  'id': 1,
  'starts_at': '2026-08-02T00:00:00+02:00',
  'ends_at': '2026-08-02T01:00:00+02:00',
  'amount': amount,
  'amount_label': label,
  'local_date': '2026-08-02',
  'local_start_time': '00:00',
  'local_end_time': '01:00',
  'hour_label': '00-01h',
  'source': 'ree_pvpc',
  'cheapest': false,
};

void main() {
  tearDown(() => ApiLanguage.tag = null);

  group('X-Language', () {
    test('is sent on every request, from the app-resolved locale', () async {
      // Not the device's: the sync widget writes what Localizations actually
      // resolved to, which is the language the screen is in.
      ApiLanguage.tag = 'ca-ES-valencia';
      final harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });
      addTearDown(harness.close);

      await harness.repository.fetchByDate('2026-08-02');

      expect(harness.adapter.sentHeaders, isNotEmpty);
      for (final headers in harness.adapter.sentHeaders) {
        expect(headers['X-Language'], 'ca-ES-valencia');
      }
    });

    test('follows an in-app override, not the device', () async {
      ApiLanguage.tag = 'de-DE';
      final harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });
      addTearDown(harness.close);
      await harness.repository.fetchByDate('2026-08-02');
      expect(harness.adapter.sentHeaders.first['X-Language'], 'de-DE');

      // The user picks Catalan from Settings; the very next call has to say so
      // or the push copy and the terms disagree with the screen.
      ApiLanguage.tag = 'ca';
      await harness.repository.fetchByDate('2026-08-03');
      expect(harness.adapter.sentHeaders.last['X-Language'], 'ca');
    });

    test('is absent rather than empty when nothing has resolved', () async {
      final harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });
      addTearDown(harness.close);

      await harness.repository.fetchByDate('2026-08-02');

      // The server documents a fallback for a missing header; an empty one is
      // a value it would have to decide what to do with.
      expect(
        harness.adapter.sentHeaders.first.containsKey('X-Language'),
        false,
      );
    });
  });

  group('amount vs amount_label', () {
    test('amount parses the same whatever the language', () async {
      // The canonical field is dot-decimal in every language and never
      // changes shape — this is the guarantee charts and sorting rest on.
      final spanish = Powerbill.fromJson(
        row(amount: '0.23052', label: '0,23052 €/kWh'),
      );
      final english = Powerbill.fromJson(
        row(amount: '0.23052', label: '0.23052 €/kWh'),
      );

      expect(spanish.value, Decimal.parse('0.23052'));
      expect(spanish.value, english.value);
      expect(spanish.amountLabel, isNot(english.amountLabel));
    });

    test('the label survives the cache round trip verbatim', () async {
      final harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          envelope([row(amount: '0.23052', label: '0,23052 €/kWh')]),
        ),
      });
      addTearDown(harness.close);

      await harness.repository.fetchByDate('2026-08-02');
      final cached = await harness.repository.getPowerbillByDate('2026-08-02');

      // Stored, not re-derived: the client cannot know the separators, the
      // symbol or the unit for a language it did not render.
      expect(cached.single.amountLabel, '0,23052 €/kWh');
    });
  });

  group('stats labels', () {
    test('are read beside the canonical values', () {
      final stats = PriceStats.fromMap(const {
        'source': 'ree_pvpc',
        'date': '2026-08-02',
        'count': 24,
        'min': '0.009',
        'max': '0.25224',
        'average': '0.13208',
        'min_label': '0,00900 €/kWh',
        'max_label': '0,25224 €/kWh',
        'average_label': '0,13208 €/kWh',
      });

      expect(stats.min, Decimal.parse('0.009'));
      expect(stats.averageLabel, '0,13208 €/kWh');
    });

    test('are empty when the day published nothing', () {
      final stats = PriceStats.fromMap(const {
        'source': 'ree_pvpc',
        'date': '2026-08-02',
        'count': 0,
        'min': null,
        'max': null,
        'average': null,
        'min_label': '',
        'max_label': '',
        'average_label': '',
      });

      // Empty label and null value together are "nothing published". Neither
      // may be rendered as a zero, and neither may print a bare unit.
      expect(stats.hasData, isFalse);
      expect(stats.averageLabel, isEmpty);
      expect(stats.average, isNull);
    });
  });

  group('sources', () {
    test('kind is the switch, kind_label is the text', () {
      final source = PriceSource.fromMap(const {
        'code': 'omie_spot',
        'name': 'Spot market (OMIE, via REData)',
        'kind': 'wholesale',
        'kind_label': 'Mercat majorista',
        'unit': 'EUR/kWh',
        'is_default': false,
      });

      expect(source.isWholesale, isTrue, reason: 'branches on kind');
      expect(source.kindLabel, 'Mercat majorista');
      // A proper noun: an organisation and a series, left alone on purpose.
      expect(source.name, 'Spot market (OMIE, via REData)');
    });
  });
}
