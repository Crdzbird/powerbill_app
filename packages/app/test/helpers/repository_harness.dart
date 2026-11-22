import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:local_isolate/local_isolate.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Serves canned JSON per request path, and records what was asked for.
///
/// `PowerbillRepository` and `PowerbillApiClientDatasource` are both sealed, so
/// they cannot be mocked from a test library. Building the real stack over an
/// in-memory database and a stubbed transport is not just a workaround — it
/// exercises the envelope decoding, the drift schema and the cache-fallback
/// logic that a mock would skip.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.responses);

  /// Path suffix -> (status, body).
  final Map<String, (int, Object?)> responses;

  /// Paths requested, in order.
  final List<String> requested = [];

  /// Full URIs requested, for asserting on query parameters.
  final List<Uri> requestedUris = [];

  /// Headers each request went out with, for asserting on the ones the
  /// interceptors attach.
  final List<Map<String, dynamic>> sentHeaders = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requested.add(options.uri.path);
    requestedUris.add(options.uri);
    sentHeaders.add(Map<String, dynamic>.from(options.headers));
    final match = responses.entries
        .where((entry) => options.uri.path.endsWith(entry.key))
        .firstOrNull;
    final (status, body) = match?.value ?? (404, null);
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

/// A real repository over an in-memory database and a stubbed transport.
class RepositoryHarness {
  RepositoryHarness([
    Map<String, (int, Object?)> responses = const {},
    SourceSelection? selection,
  ]) : adapter = FakeAdapter(responses) {
    database = PowerbillDatabase.forTesting(NativeDatabase.memory());
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = adapter;
    repository = PowerbillUsecase(
      powerbillApiClient: PowerbillApiClient(
        dio: dio,
        // Inline, so a test never races a background isolate.
        isolate: const InlineIsolateRunner(),
      ),
      powerbillDao: database.powerbillDao,
      selection: selection ?? const ServerDefaultSource(),
    );
  }

  final FakeAdapter adapter;
  late final PowerbillDatabase database;
  late final PowerbillRepository repository;

  /// Seeds the cache directly, bypassing the network.
  Future<void> seed(List<PowerbillEntity> rows) =>
      database.powerbillDao.insertPowerbills(rows);

  Future<void> close() => database.close();
}

/// Intervals of [each] length, anchored at an absolute instant.
///
/// [from] is an absolute instant and [localDate] is the tariff day the rows
/// declare — deliberately independent, exactly as the API sends them. Tests
/// anchor [from] to the same `now` they pass the cubit, so they do not depend
/// on the machine's timezone.
List<PowerbillEntity> intervalsFrom(
  List<String> prices, {
  required DateTime from,
  String localDate = '2026-08-02',
  Duration each = const Duration(hours: 1),
  String sourceCode = 'ree_pvpc',
  int firstLabelMinute = 0,
  String amountLabel = '',
}) {
  final start = from.toUtc();
  return [
    for (var i = 0; i < prices.length; i++)
      PowerbillEntity(
        id: Object.hash(localDate, sourceCode, i),
        sourceCode: sourceCode,
        startsAt: start.add(each * i),
        endsAt: start.add(each * (i + 1)),
        amount: prices[i],
        amountLabel: amountLabel,
        amountWithTax: '',
        amountWithTaxLabel: '',
        localDate: localDate,
        localStartTime: _clock(firstLabelMinute + each.inMinutes * i),
        localEndTime: _clock(firstLabelMinute + each.inMinutes * (i + 1)),
        hourLabel: '',
        periodLabel: '',
        labelLanguage: '',
        cheapest: false,
      ),
  ];
}

/// Renders a minute-of-day as the `HH:mm` wall clock the API pre-renders.
String _clock(int minuteOfDay) {
  final minutes = minuteOfDay % (24 * 60);
  final h = (minutes ~/ 60).toString().padLeft(2, '0');
  final m = (minutes % 60).toString().padLeft(2, '0');
  return '$h:$m';
}

/// The `{data, meta}` envelope the API wraps everything in.
Map<String, Object?> envelope(Object? data, {Map<String, Object?>? meta}) => {
  'data': data,
  'meta': meta ?? {'timezone': 'Europe/Madrid'},
};
