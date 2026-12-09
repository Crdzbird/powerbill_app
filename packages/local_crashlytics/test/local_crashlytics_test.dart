import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_crashlytics/local_crashlytics.dart';
import 'package:mocktail/mocktail.dart';

class _MockCrashlytics extends Mock implements FirebaseCrashlytics {}

void main() {
  late _MockCrashlytics firebase;

  setUp(() {
    firebase = _MockCrashlytics();
    when(
      () => firebase.setCrashlyticsCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    when(() => firebase.setCustomKey(any(), any())).thenAnswer((_) async {});
  });

  group('collection', () {
    test('follows consent in a release build', () async {
      final crash = LocalCrashlytics(firebase, debug: false);

      await crash.setCollection(allowed: true);
      verify(() => firebase.setCrashlyticsCollectionEnabled(true)).called(1);

      await crash.setCollection(allowed: false);
      verify(() => firebase.setCrashlyticsCollectionEnabled(false)).called(1);
    });

    test(
      'stays off in a debug build, which tests are, even with consent',
      () async {
        await LocalCrashlytics(firebase).setCollection(allowed: true);

        verify(() => firebase.setCrashlyticsCollectionEnabled(false)).called(1);
        verifyNever(() => firebase.setCrashlyticsCollectionEnabled(true));
      },
    );
  });

  test('sets every custom key it is given', () async {
    await LocalCrashlytics(firebase).setKeys({
      'flavor': 'production',
      'app_version': '1.1.2+13',
    });

    verify(() => firebase.setCustomKey('flavor', 'production')).called(1);
    verify(() => firebase.setCustomKey('app_version', '1.1.2+13')).called(1);
  });

  testWidgets('framework and async errors are reported as non-fatal', (
    tester,
  ) async {
    final crash = MemoryCrashlytics();
    final framework = FlutterError.onError;
    final dispatcher = PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = framework;
      PlatformDispatcher.instance.onError = dispatcher;
    });
    FlutterError.onError = null;

    CrashHooks.install(crash);
    FlutterError.onError?.call(
      FlutterErrorDetails(exception: StateError('layout')),
    );
    final handled = PlatformDispatcher.instance.onError?.call(
      StateError('async'),
      StackTrace.empty,
    );

    expect(handled, isTrue);
    expect(crash.errors.map((it) => it.fatal), [false, false]);
  });
}
