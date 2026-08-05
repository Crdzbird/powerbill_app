@TestOn('vm')
library;

import 'package:app/presentation/consent/analytics_consent_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Analytics is off before this is answered — the platform keys disable
/// collection at process start — so the sheet's job is to be a real question,
/// not a formality on top of collection that already began.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required VoidCallback onAllow,
    required VoidCallback onDecline,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: AnalyticsConsentSheet(
            onAllow: onAllow,
            onDecline: onDecline,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('declining is as reachable as allowing', (tester) async {
    // A consent prompt whose "no" is hard to find is not consent. Both are
    // buttons, both are on screen, neither is hidden behind a scroll.
    await pump(tester, onAllow: () {}, onDecline: () {});

    expect(find.text('Allow'), findsOneWidget);
    expect(find.text('No thanks'), findsOneWidget);
    expect(tester.getSize(find.text('No thanks')).width, greaterThan(0));
  });

  testWidgets('each button reports its own answer', (tester) async {
    var allowed = false;
    var declined = false;
    await pump(
      tester,
      onAllow: () => allowed = true,
      onDecline: () => declined = true,
    );

    await tester.tap(find.text('No thanks'));
    expect(declined, isTrue);
    expect(allowed, isFalse);

    await tester.tap(find.text('Allow'));
    expect(allowed, isTrue);
  });

  testWidgets('it says what is not collected, not just what is', (
    tester,
  ) async {
    // The wording has to hold up against the App Store privacy label, which
    // declares a device identifier. "We collect nothing" would contradict it.
    await pump(tester, onAllow: () {}, onDecline: () {});

    expect(find.textContaining('no accounts'), findsOneWidget);
    expect(find.textContaining('never collect your name'), findsOneWidget);
    expect(find.textContaining('random identifier'), findsOneWidget);
  });

  testWidgets('both documents are reachable before deciding', (tester) async {
    // Being asked to decide with the terms two screens away is being asked to
    // guess.
    await pump(tester, onAllow: () {}, onDecline: () {});

    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Terms of Service'), findsOneWidget);
  });
}
