import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  group('ApiEnvelopeDecoder.decodeList', () {
    test('unwraps {data, meta} and exposes meta.source', () {
      final body = {
        'data': [
          {
            'id': 1,
            'starts_at': '2026-08-02T00:00:00+02:00',
            'ends_at': '2026-08-02T01:00:00+02:00',
            'amount': '0.20669',
            'source': 'ree_pvpc',
            'hour_label': '00-01h',
          },
        ],
        'meta': {
          'timezone': 'Europe/Madrid',
          'count': 24,
          'source': 'ree_pvpc',
          'resolution': 'native',
        },
      };

      final envelope = ApiEnvelopeDecoder.decodeList(body, Powerbill.fromMap);

      expect(envelope, isNotNull);
      expect(envelope!.data, hasLength(1));
      expect(envelope.data.first.amount, '0.20669');
      expect(envelope.meta.source, 'ree_pvpc');
      expect(envelope.meta.count, 24);
      expect(envelope.meta.timezone, 'Europe/Madrid');
      expect(envelope.meta.resolution, 'native');
    });

    test('accepts a raw JSON string body', () {
      final envelope = ApiEnvelopeDecoder.decodeList(
        json.encode({
          'data': [
            {'id': 7, 'amount': '0.1'},
          ],
          'meta': {'count': 1},
        }),
        Powerbill.fromMap,
      );

      expect(envelope!.data.single.id, 7);
      expect(envelope.meta.count, 1);
    });

    test('rejects the old bare top-level array', () {
      // The previous backend served this shape. It must be reported as
      // undecodable rather than throwing somewhere up in the widget tree.
      final envelope = ApiEnvelopeDecoder.decodeList(
        [
          {'id': 1, 'amount': '0.1'},
        ],
        Powerbill.fromMap,
      );

      expect(envelope, isNull);
    });

    test('returns an empty list for an empty data array', () {
      final envelope = ApiEnvelopeDecoder.decodeList(
        {
          'data': <dynamic>[],
          'meta': {'count': 0, 'source': 'omie_spot'},
        },
        Powerbill.fromMap,
      );

      expect(envelope!.data, isEmpty);
      expect(envelope.meta.source, 'omie_spot');
    });

    test('a missing meta block falls back to defaults, it does not throw', () {
      final envelope = ApiEnvelopeDecoder.decodeList(
        {
          'data': [
            {'id': 1},
          ],
        },
        Powerbill.fromMap,
      );

      expect(envelope!.meta.timezone, 'Europe/Madrid');
      expect(envelope.meta.source, isNull);
    });

    test('does not assume 24 rows a day', () {
      // 96 rows: the wholesale series on 15-minute intervals.
      final rows = List.generate(
        96,
        (i) => {'id': i, 'amount': '0.1', 'hour_label': '$i'},
      );
      final envelope = ApiEnvelopeDecoder.decodeList(
        {
          'data': rows,
          'meta': {'count': 96, 'resolution': 'native'},
        },
        Powerbill.fromMap,
      );

      expect(envelope!.data, hasLength(96));
      expect(envelope.meta.count, 96);
    });

    test('handles a 23-hour DST day', () {
      final rows = List.generate(23, (i) => {'id': i, 'amount': '0.1'});
      final envelope = ApiEnvelopeDecoder.decodeList(
        {
          'data': rows,
          'meta': {'count': 23},
        },
        Powerbill.fromMap,
      );

      expect(envelope!.data, hasLength(23));
    });
  });

  group('ApiEnvelopeDecoder.decodeObject', () {
    test('unwraps a single resource', () {
      final envelope = ApiEnvelopeDecoder.decodeObject(
        {
          'data': {'code': 'ree_pvpc', 'unit': 'EUR/kWh', 'is_default': true},
          'meta': {'timezone': 'Europe/Madrid', 'count': 1},
        },
        PriceSource.fromMap,
      );

      expect(envelope!.data.code, 'ree_pvpc');
      expect(envelope.data.unit, 'EUR/kWh');
      expect(envelope.data.isDefault, isTrue);
    });

    test('returns null when data is not an object', () {
      final envelope = ApiEnvelopeDecoder.decodeObject(
        {'data': <dynamic>[]},
        PriceSource.fromMap,
      );
      expect(envelope, isNull);
    });
  });
}
