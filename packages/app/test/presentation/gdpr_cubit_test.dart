import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_firebase/local_firebase.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';

/// Only the SDK is faked. `AnalyticsDatasource`, `GdprLocalDatasource` and
/// `PreferencesDataSource` are all sealed, but sealing forbids subtyping, not
/// use — so the real `Analytic`, `Gdpr` and `MemoryPreferences` are what these
/// exercise, and only `FirebaseAnalytics` is stood in for.
class _MockAnalytics extends Mock implements FirebaseAnalytics {}

class _MockApp extends Mock implements FirebaseApp {}

void main() {
  late _MockAnalytics analytics;
  late _MockApp app;

  /// Builds the cubit over a store seeded with [stored].
  ///
  /// [collecting] is what the SDK claims, independently of the record — the
  /// two disagreeing is the whole subject here.
  (GdprCubit, MemoryPreferences) build({
    bool? stored,
    bool collecting = false,
  }) {
    when(() => analytics.app).thenReturn(app);
    when(() => app.isAutomaticDataCollectionEnabled).thenReturn(collecting);
    when(
      () => analytics.setAnalyticsCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    when(
      () => app.setAutomaticDataCollectionEnabled(any()),
    ).thenAnswer((_) async {});

    final preferences = MemoryPreferences(
      initial: stored == null ? null : {'analyticsAllowed': stored},
    );
    return (GdprCubit(Gdpr(Analytic(analytics)), preferences), preferences);
  }

  setUp(() {
    analytics = _MockAnalytics();
    app = _MockApp();
    registerFallbackValue(false);
  });

  test('no stored answer means no', () {
    final (cubit, _) = build();
    expect(cubit.state, isFalse);
  });

  test('the SDK saying yes does not count as an answer', () {
    // The bug, pinned. Firebase's app-wide flag defaults to enabled, so the
    // cubit used to report consent on an install that had never been asked.
    final (cubit, _) = build(collecting: true);
    expect(
      cubit.state,
      isFalse,
      reason: 'a default is not something the user said',
    );
  });

  test('a stored yes is honoured', () {
    final (cubit, _) = build(stored: true);
    expect(cubit.state, isTrue);
  });

  test('agreeing records it and turns both switches on', () async {
    final (cubit, preferences) = build();
    await cubit.enableGdpr();

    expect(cubit.state, isTrue);
    expect(preferences.values['analyticsAllowed'], isTrue);
    // Both, not one: Analytics reads its own flag before the app-wide one, so
    // setting only the app flag left it doing whatever the manifest said.
    verify(() => analytics.setAnalyticsCollectionEnabled(true)).called(1);
    verify(() => app.setAutomaticDataCollectionEnabled(true)).called(1);
  });

  test('refusing records it and turns both switches off', () async {
    final (cubit, preferences) = build(stored: true);
    await cubit.disableGdpr();

    expect(cubit.state, isFalse);
    expect(preferences.values['analyticsAllowed'], isFalse);
    verify(() => analytics.setAnalyticsCollectionEnabled(false)).called(1);
    verify(() => app.setAutomaticDataCollectionEnabled(false)).called(1);
  });

  group('applyStored', () {
    test('pushes a refusal into an SDK that is collecting', () async {
      // An install upgrading from the build where declining did nothing.
      final (cubit, _) = build(collecting: true);
      await cubit.applyStored();

      verify(() => analytics.setAnalyticsCollectionEnabled(false)).called(1);
      verify(() => app.setAutomaticDataCollectionEnabled(false)).called(1);
      expect(cubit.state, isFalse);
    });

    test('does not flatten a stored yes', () async {
      // It runs on every launch, so reading the wrong thing here would revoke
      // the consent of everyone who gave it, silently, one launch later.
      final (cubit, preferences) = build(stored: true);
      await cubit.applyStored();

      expect(cubit.state, isTrue);
      expect(preferences.values['analyticsAllowed'], isTrue);
      verify(() => analytics.setAnalyticsCollectionEnabled(true)).called(1);
    });
  });
}
