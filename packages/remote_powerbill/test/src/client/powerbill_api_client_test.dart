import 'dart:convert';
import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Serves canned responses and records what was asked for.
///
/// A real [Dio] on top of this exercises the actual request building and JSON
/// decoding, which a mocked Dio would skip.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.body);

  final int status;
  final Object? body;

  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      body == null ? '' : json.encode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

({PowerbillApiClient client, _FakeAdapter adapter}) _clientWith(
  int status,
  Object? body, {
  IsolateRunner isolate = const InlineIsolateRunner(),
}) {
  final adapter = _FakeAdapter(status, body);
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
    ..httpClientAdapter = adapter;
  return (
    client: PowerbillApiClient(dio: dio, isolate: isolate),
    adapter: adapter,
  );
}

void main() {
  _offThreadDecoding();

  group('fetchPowerbills', () {
    test('unwraps the envelope and surfaces meta.source', () async {
      final setup = _clientWith(200, {
        'data': [
          {
            'id': 1,
            'starts_at': '2026-08-02T12:00:00+02:00',
            'ends_at': '2026-08-02T13:00:00+02:00',
            'amount': '0.20669',
            'source': 'ree_pvpc',
            'local_date': '2026-08-02',
            'local_start_time': '12:00',
            'local_end_time': '13:00',
            'hour_label': '12-13h',
          },
        ],
        'meta': {
          'timezone': 'Europe/Madrid',
          'count': 1,
          'source': 'ree_pvpc',
          'resolution': 'native',
        },
      });

      final (error, envelope) = await setup.client.fetchPowerbills();

      expect(error, isNull);
      expect(envelope!.data.single.hourLabel, '12-13h');
      expect(envelope.meta.source, 'ree_pvpc');
    });

    test('a bare top-level array is reported, not thrown', () async {
      // The shape the previous backend served.
      final setup = _clientWith(200, [
        {'id': 1, 'amount': '0.1'},
      ]);

      final (error, envelope) = await setup.client.fetchPowerbills();

      expect(envelope, isNull);
      expect(error, isNotNull);
      expect(error!.code, ApiErrorCode.unknown);
    });

    test('sends date as yyyy-MM-dd', () async {
      final setup = _clientWith(200, {
        'data': <dynamic>[],
        'meta': <String, dynamic>{},
      });

      await setup.client.fetchPowerbillsByLocalDate(
        '2026-08-02',
        source: 'omie_spot',
        resolution: PriceResolutionEnum.hourly,
      );

      final uri = setup.adapter.lastRequest!.uri;
      expect(uri.path, '/api/powerbills');
      expect(uri.queryParameters['date'], '2026-08-02');
      expect(uri.queryParameters['source'], 'omie_spot');
      expect(uri.queryParameters['resolution'], 'hourly');
    });

    test('sends start/end as RFC 3339 WITH an explicit offset', () async {
      final setup = _clientWith(200, {
        'data': <dynamic>[],
        'meta': <String, dynamic>{},
      });

      // A local DateTime. Serialised naively this would carry no offset at
      // all, and the API answers 400 rather than guessing the zone.
      await setup.client.fetchPowerbills(
        start: DateTime.utc(2026, 8, 2, 10).toLocal(),
        end: DateTime.utc(2026, 8, 2, 11).toLocal(),
      );

      final query = setup.adapter.lastRequest!.uri.queryParameters;
      expect(query['start'], endsWith('Z'));
      expect(query['end'], endsWith('Z'));
      expect(DateTime.parse(query['start']!), DateTime.utc(2026, 8, 2, 10));
    });

    test('omits parameters that were not supplied', () async {
      final setup = _clientWith(200, {
        'data': <dynamic>[],
        'meta': <String, dynamic>{},
      });

      await setup.client.fetchPowerbills();

      expect(setup.adapter.lastRequest!.uri.queryParameters, isEmpty);
    });

    test('a 400 comes back as an invalidRequest user error', () async {
      final setup = _clientWith(400, {
        'error': {
          'code': 'invalid_request',
          'message': 'start must include a UTC offset',
        },
      });

      final (error, envelope) = await setup.client.fetchPowerbills();

      expect(envelope, isNull);
      expect(error!.code, ApiErrorCode.invalidRequest);
      expect(error.isUserError, isTrue);
      expect(error.statusCode, 400);
    });

    test('a 503 comes back as retryable', () async {
      final setup = _clientWith(503, {
        'error': {'code': 'upstream_unavailable', 'message': 'all down'},
      });

      final (error, _) = await setup.client.fetchPowerbills();

      expect(error!.code, ApiErrorCode.upstreamUnavailable);
      expect(error.isRetryable, isTrue);
    });

    test('a 96-row 15-minute day is returned whole', () async {
      final setup = _clientWith(200, {
        'data': List.generate(
          96,
          (i) => {
            'id': i,
            'amount': i.isEven ? '0.05' : '-0.0003',
            'hour_label': '00:00-00:15',
            'source': 'omie_spot',
          },
        ),
        'meta': {'count': 96, 'source': 'omie_spot', 'resolution': 'native'},
      });

      final (_, envelope) = await setup.client.fetchPowerbills(
        source: 'omie_spot',
      );

      expect(envelope!.data, hasLength(96));
      expect(envelope.meta.count, 96);
      expect(envelope.data[1].value, Decimal.parse('-0.0003'));
      expect(envelope.data[1].isNegative, isTrue);
    });
  });

  group('prices/current', () {
    test('unwraps a single-object envelope', () async {
      final setup = _clientWith(200, {
        'data': {
          'id': 12,
          'starts_at': '2026-08-02T12:00:00+02:00',
          'ends_at': '2026-08-02T13:00:00+02:00',
          'amount': '0.20669',
          'hour_label': '12-13h',
        },
        'meta': {'count': 1, 'source': 'ree_pvpc'},
      });

      final (error, envelope) = await setup.client.fetchCurrentPrice();

      expect(error, isNull);
      expect(envelope!.data.id, 12);
      expect(envelope.data.hourLabel, '12-13h');
    });

    test('404 means nothing ingested yet, and says so by code', () async {
      final setup = _clientWith(404, {
        'error': {'code': 'not_found', 'message': 'no interval covers now'},
      });

      final (error, _) = await setup.client.fetchCurrentPrice();

      expect(error!.code, ApiErrorCode.notFound);
      expect(error.isRetryable, isFalse);
    });
  });

  group('prices/stats', () {
    test('null aggregates survive the round trip as null', () async {
      final setup = _clientWith(200, {
        'data': {
          'source': 'omie_spot',
          'date': '2026-08-02',
          'count': 0,
          'min': null,
          'max': null,
          'average': null,
        },
        'meta': {'count': 1},
      });

      final (_, envelope) = await setup.client.fetchPriceStats(
        source: 'omie_spot',
      );

      expect(envelope!.data.hasData, isFalse);
      expect(envelope.data.min, isNull);
      expect(envelope.data.average, isNull);
    });
  });

  group('refresh', () {
    test('is a POST, not a GET', () async {
      final setup = _clientWith(200, {'ok': true});

      final (error, ok) = await setup.client.refresh();

      expect(error, isNull);
      expect(ok, isTrue);
      expect(setup.adapter.lastRequest!.method, 'POST');
      expect(setup.adapter.lastRequest!.uri.path, '/api/refresh');
    });
  });

  group('subscriptions', () {
    test('POSTs the complete topic set, not a delta', () async {
      final setup = _clientWith(200, {
        'data': {
          'device_token': 'abc',
          'topics': ['lowest_fare', 'above_avg'],
        },
        'meta': <String, dynamic>{},
      });

      final (error, envelope) = await setup.client.subscribe(
        deviceToken: 'abc',
        topics: {'lowest_fare', 'cheapest_window'},
      );

      expect(error, isNull);
      final body =
          jsonDecode(setup.adapter.lastRequest!.data as String)
              as Map<String, dynamic>;
      expect(body['device_token'], 'abc');
      // What went out, not what came back: the point of the test is that the
      // POST carries the full desired set rather than a delta.
      expect(
        body['topics'],
        unorderedEquals(<String>['lowest_fare', 'cheapest_window']),
      );
      expect(envelope!.data.topics, hasLength(2));
    });

    test('sending one topic implies unsubscribing from the other', () async {
      final setup = _clientWith(200, {
        'data': {
          'device_token': 'abc',
          'topics': ['lowest_fare'],
        },
        'meta': <String, dynamic>{},
      });

      final (_, envelope) = await setup.client.subscribe(
        deviceToken: 'abc',
        topics: {'lowest_fare'},
      );

      final body =
          jsonDecode(setup.adapter.lastRequest!.data as String)
              as Map<String, dynamic>;
      expect(body['topics'], <String>['lowest_fare']);
      expect(envelope!.data.has('lowest_fare'), isTrue);
      expect(envelope.data.has('cheapest_window'), isFalse);
    });

    test('unsubscribe sends the id as a header, not in the path', () async {
      // It used to be a path segment, which put a bearer credential into
      // Cloud Run's request log.
      final setup = _clientWith(204, null);

      final (error, ok) = await setup.client.unsubscribe('abc');

      expect(error, isNull);
      expect(ok, isTrue);
      expect(setup.adapter.lastRequest!.method, 'DELETE');
      expect(setup.adapter.lastRequest!.uri.path, '/api/subscriptions');
      expect(setup.adapter.lastRequest!.headers['X-Device-Token'], 'abc');
    });

    test('a topic this build has never heard of is kept', () async {
      // This assertion used to be the other way round, and the old behaviour
      // was the bug: topics were an enum, an unknown wire name mapped to null,
      // and a device subscribed to something newer than the app silently
      // loaded as not subscribed to it — then the next write unsubscribed it.
      // Names are plain strings now precisely so that cannot happen.
      final setup = _clientWith(200, {
        'data': {
          'device_token': 'abc',
          'topics': ['lowest_fare', 'a_topic_this_build_does_not_know'],
        },
        'meta': <String, dynamic>{},
      });

      final (error, envelope) = await setup.client.fetchSubscription('abc');

      expect(error, isNull);
      expect(envelope!.data.topics, {
        'lowest_fare',
        'a_topic_this_build_does_not_know',
      });
    });
  });

  group('sources', () {
    test('exposes unit and filters the scraped cross-check feed', () async {
      final setup = _clientWith(200, {
        'data': [
          {
            'code': 'ree_pvpc',
            'name': 'PVPC (Red Electrica REData)',
            'kind': 'regulated',
            'unit': 'EUR/kWh',
            'is_default': true,
          },
          {
            'code': 'omie_spot',
            'name': 'Spot market (OMIE, via REData)',
            'kind': 'wholesale',
            'unit': 'EUR/kWh',
            'is_default': false,
          },
          {
            'code': 'tarifaluzhora_pvpc',
            'name': 'PVPC (tarifaluzhora.es, scraped)',
            'kind': 'regulated',
            'unit': 'EUR/kWh',
            'is_default': false,
          },
        ],
        'meta': {'timezone': 'Europe/Madrid', 'count': 3},
      });

      final (_, envelope) = await setup.client.fetchSources();
      final sources = envelope!.data;

      expect(sources, hasLength(3));
      expect(sources.every((s) => s.unit == 'EUR/kWh'), isTrue);
      expect(sources.firstWhere((s) => s.isDefault).code, 'ree_pvpc');
      expect(sources.firstWhere((s) => s.isWholesale).code, 'omie_spot');
      expect(
        sources.where((s) => s.isUserSelectable).map((s) => s.code),
        <String>['ree_pvpc', 'omie_spot'],
      );
    });
  });

  group('health', () {
    test('200 is healthy', () async {
      final setup = _clientWith(200, {'status': 'ok'});
      expect(await setup.client.health(), (null, true));
    });

    test('503 is degraded, reported as false rather than an error', () async {
      final setup = _clientWith(503, {
        'error': {'code': 'upstream_unavailable', 'message': 'degraded'},
      });

      final (error, healthy) = await setup.client.health();

      expect(error, isNull);
      expect(healthy, isFalse);
    });
  });
}

/// The list endpoints hand their decoding to a background isolate once the
/// body is big enough. Everything the app trusts has to survive that copy —
/// most of all the exact `Decimal`, which is the reason prices are strings on
/// the wire in the first place.
void _offThreadDecoding() {
  group('decoding off the main isolate', () {
    Map<String, Object?> row(int i, String amount) => {
      'id': i,
      'starts_at': '2026-08-02T00:00:00Z',
      'ends_at': '2026-08-02T01:00:00Z',
      'amount': amount,
      'source': 'ree_pvpc',
      'local_date': '2026-08-02',
      'local_start_time': '00:00',
      'local_end_time': '01:00',
      'hour_label': '00-01h',
      'cheapest': false,
    };

    test('returns the same rows the inline path would', () async {
      final body = {
        'data': [
          for (var i = 0; i < 30; i++) row(i, '0.2066$i'),
        ],
        'meta': {
          'count': 30,
          'timezone': 'Europe/Madrid',
          'source': 'ree_pvpc',
        },
      };

      // threshold: 1 forces the hop regardless of how small the stub is.
      final offThread = _clientWith(
        200,
        body,
        isolate: const ComputeIsolateRunner(threshold: 1),
      );
      final inline = _clientWith(200, body);

      final (offError, offResult) = await offThread.client.fetchPowerbills();
      final (inError, inResult) = await inline.client.fetchPowerbills();

      expect(offError, isNull);
      expect(inError, isNull);
      expect(offResult!.data, hasLength(30));
      expect(
        offResult.data.map((p) => p.amount),
        inResult!.data.map((p) => p.amount),
      );
      expect(offResult.meta.source, inResult.meta.source);
    });

    test('an exact price is not rounded by the crossing', () async {
      // A double would lose this. The whole point of keeping amount a String
      // is that it never becomes one, isolate boundary included.
      const exact = '-0.000123456789012345';
      final setup = _clientWith(
        200,
        {
          'data': [row(1, exact)],
          'meta': {'count': 1, 'timezone': 'Europe/Madrid'},
        },
        isolate: const ComputeIsolateRunner(threshold: 1),
      );

      final (error, result) = await setup.client.fetchPowerbills();

      expect(error, isNull);
      expect(result!.data.single.amount, exact);
      expect(result.data.single.value, Decimal.parse(exact));
    });

    test('a malformed body reports as malformed, not as a crash', () async {
      final setup = _clientWith(
        200,
        {'not': 'an envelope'},
        isolate: const ComputeIsolateRunner(threshold: 1),
      );

      final (error, result) = await setup.client.fetchPowerbills();

      // The value here is that it comes back as a value at all: a body the
      // isolate cannot make sense of must not surface as a crash on the
      // other side of the boundary.
      expect(result, isNull);
      expect(error?.code, ApiErrorCode.unknown);
      expect(error?.message, contains('envelope'));
    });
  });
}
