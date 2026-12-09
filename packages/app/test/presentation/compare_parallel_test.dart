@TestOn('vm')
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import '../helpers/repository_harness.dart';

/// Holds every response until [release], so a test can see what was asked
/// for before anything came back.
final class _GatedAdapter implements HttpClientAdapter {
  _GatedAdapter(this._inner);

  final FakeAdapter _inner;
  final Completer<void> _gate = Completer<void>();

  /// Paths asked for so far, answered or not.
  List<String> get requested => _inner.requested;

  /// Lets every held response through.
  void release() => _gate.complete();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final response = await _inner.fetch(options, requestStream, cancelFuture);
    await _gate.future;
    return response;
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('the catalogue and the comparison are asked for together', () async {
    final adapter = _GatedAdapter(
      FakeAdapter({
        '/api/sources': (200, envelope(const <Object?>[])),
        '/api/prices/compare': (200, envelope(const <Object?>[])),
      }),
    );
    final database = PowerbillDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final cubit = CompareCubit(
      PowerbillUsecase(
        powerbillApiClient: PowerbillApiClient(
          dio: Dio(BaseOptions(baseUrl: 'https://example.test'))
            ..httpClientAdapter = adapter,
          isolate: const InlineIsolateRunner(),
        ),
        powerbillDao: database.powerbillDao,
      ),
    );

    final loading = cubit.load(localDate: '2026-08-02');
    for (var turn = 0; turn < 20; turn++) {
      await Future<void>.delayed(Duration.zero);
    }

    expect(
      adapter.requested,
      containsAll(['/api/sources', '/api/prices/compare']),
      reason: 'the second used to wait for the first to come back',
    );

    adapter.release();
    await loading;
    expect(cubit.state, isA<CompareLoaded>());
  });
}
