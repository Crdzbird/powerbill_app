import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_topics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('topic names', () {
    test('follow alerts.<kind>.<series>.<lang>', () {
      expect(
        AlertTopics.name(AlertKind.cheapestHour, 'ree_pvpc', 'en'),
        'alerts.cheapest_hour.ree_pvpc.en',
      );
      expect(
        AlertTopics.name(AlertKind.tomorrowCheapest, 'ree_pvpc_cym', 'zh'),
        'alerts.tomorrow_cheapest.ree_pvpc_cym.zh',
      );
    });

    test('take the language from a full locale tag', () {
      expect(AlertTopics.languageOf('ca-ES-valencia'), 'ca');
      expect(AlertTopics.languageOf('en_GB'), 'en');
      expect(AlertTopics.languageOf('PT'), 'pt');
    });

    test('fall back to Spanish for a language the server does not write', () {
      expect(AlertTopics.languageOf('ja'), 'es');
      expect(AlertTopics.languageOf(''), 'es');
    });

    test('cover exactly the seventeen contract languages', () {
      expect(
        AlertTopics.languages,
        {
          ...['ar', 'ca', 'de', 'en', 'es', 'eu', 'fr', 'gl', 'it'],
          ...['nl', 'pl', 'pt', 'ro', 'ru', 'sv', 'uk', 'zh'],
        },
      );
    });
  });

  group('the desired set', () {
    test('has one topic per enabled broadcast kind', () {
      expect(
        AlertTopics.desired(
          enabled: {AlertKind.priceSpike, AlertKind.cheapestWindow},
          series: 'ree_pvpc',
          language: 'fr',
        ),
        {
          'alerts.price_spike.ree_pvpc.fr',
          'alerts.cheapest_window.ree_pvpc.fr',
        },
      );
    });

    test('leaves out the kinds that stay on the phone', () {
      expect(
        AlertTopics.desired(
          enabled: {AlertKind.belowPrice, AlertKind.weekly},
          series: 'ree_pvpc',
          language: 'es',
        ),
        isEmpty,
      );
    });

    test('names the four broadcast kinds and no others', () {
      expect(AlertKind.broadcasts.map((kind) => kind.wire), [
        'cheapest_hour',
        'cheapest_window',
        'price_spike',
        'tomorrow_cheapest',
      ]);
    });
  });
}
