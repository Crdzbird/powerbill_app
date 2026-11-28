import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_crashlytics/local_crashlytics.dart';
import 'package:local_firebase/local_firebase.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';

class _MockAnalytics extends Mock implements FirebaseAnalytics {}

class _MockApp extends Mock implements FirebaseApp {}

void main() {
  late MemoryCrashlytics crash;

  GdprCubit cubit({bool? stored}) {
    final analytics = _MockAnalytics();
    final app = _MockApp();
    when(() => analytics.app).thenReturn(app);
    when(() => app.isAutomaticDataCollectionEnabled).thenReturn(false);
    when(
      () => analytics.setAnalyticsCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    when(
      () => app.setAutomaticDataCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    return GdprCubit(
      Gdpr(Analytic(analytics), crashReports: crash),
      MemoryPreferences(
        initial: stored == null ? null : {'analyticsAllowed': stored},
      ),
    );
  }

  setUpAll(() => registerFallbackValue(false));

  setUp(() => crash = MemoryCrashlytics()..collecting = true);

  test('crash reports are off on an install never asked', () async {
    await cubit().applyStored();
    expect(crash.collecting, isFalse);
  });

  test('accepting analytics turns crash reports on', () async {
    final consent = cubit();
    await consent.enableGdpr();
    expect(crash.collecting, isTrue);
  });

  test('revoking it turns them off again', () async {
    final consent = cubit(stored: true);
    await consent.applyStored();
    expect(crash.collecting, isTrue);

    await consent.disableGdpr();
    expect(crash.collecting, isFalse);
  });
}
