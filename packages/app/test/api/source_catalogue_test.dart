@TestOn('vm')
library;

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import '../helpers/repository_harness.dart';

/// `GET /api/sources` used to go out on every cold start and every Compare
/// load, for a list that changes when the backend ships a series.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  const path = '/api/sources';
  final monday = DateTime(2026, 8, 3, 9);

  final catalogue = envelope([
    {
      'code': 'ree_pvpc',
      'name': 'PVPC (Red Electrica REData)',
      'kind': 'regulated',
      'kind_label': 'Regulada',
      'unit': 'EUR/kWh',
      'is_default': true,
    },
    {
      'code': 'omie_spot',
      'name': 'Spot market (OMIE, via REData)',
      'kind': 'wholesale',
      'kind_label': 'Mayorista',
      'unit': 'EUR/kWh',
      'is_default': false,
    },
  ]);

  int asked() => harness.adapter.requested.where((p) => p == path).length;

  Future<(ApiError?, List<PriceSource>?)> readAt(DateTime at) =>
      withClock(Clock.fixed(at), harness.repository.sources);

  test('a second read within a day asks nothing', () async {
    harness = RepositoryHarness({path: (200, catalogue)});

    final (_, first) = await readAt(monday);
    final (error, second) = await readAt(
      monday.add(const Duration(hours: 23)),
    );

    expect(asked(), 1, reason: 'every read used to ask');
    expect(error, isNull);
    expect(second, unorderedEquals(first!));
    expect(
      second!.firstWhere((s) => s.code == 'ree_pvpc').kindLabel,
      'Regulada',
    );
  });

  test('a day-old catalogue is asked for again', () async {
    harness = RepositoryHarness({path: (200, catalogue)});

    await readAt(monday);
    await readAt(monday.add(const Duration(hours: 25)));

    expect(asked(), 2);
  });

  test('a stale catalogue still answers when the network fails', () async {
    harness = RepositoryHarness({path: (200, catalogue)});
    await readAt(monday);
    harness.adapter.responses[path] = (503, null);

    final (error, sources) = await readAt(monday.add(const Duration(days: 3)));

    expect(error, isNull);
    expect(
      sources!.map((s) => s.code),
      unorderedEquals(['ree_pvpc', 'omie_spot']),
    );
  });

  test('an empty cache still reports the failure', () async {
    harness = RepositoryHarness({path: (503, null)});

    final (error, sources) = await readAt(monday);

    expect(error, isNotNull);
    expect(sources, isNull);
  });

  test('a catalogue in another language is asked for again', () async {
    harness = RepositoryHarness({path: (200, catalogue)});
    addTearDown(() => ApiLanguage.tag = null);

    ApiLanguage.tag = 'es';
    await readAt(monday);
    ApiLanguage.tag = 'en';
    await readAt(monday.add(const Duration(minutes: 5)));

    expect(asked(), 2, reason: 'the kind labels are translated');
  });

  test('overlapping reads share one request', () async {
    harness = RepositoryHarness({path: (200, catalogue)});

    await Future.wait([readAt(monday), readAt(monday)]);

    expect(asked(), 1);
  });

  test('a stub row for a cached price is not a catalogue', () async {
    harness = RepositoryHarness({path: (200, catalogue)});
    await harness.seed(intervalsFrom(['0.10'], from: monday));

    await readAt(monday);

    expect(asked(), 1);
  });
}
