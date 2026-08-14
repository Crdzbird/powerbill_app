@TestOn('vm')
library;

import 'package:app/presentation/consent/analytics_consent_sheet.dart';
import 'package:app/presentation/consent/haptic_cue_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The first-run questions have to stay answerable on a short screen.
///
/// Both sheets used to size themselves to their words, which overflowed by 74
/// pixels on a 360 by 640 phone and put the buttons under the gesture bar. The
/// app was unusable on its own first screen, and only on the small devices
/// least likely to be the one it was developed on.
///
/// The heights below are not device sizes. They are the height the sheet is
/// *given*, which is what a modal bottom sheet decides and what the bug was
/// really about: 225 is roughly the 9 of 16 a plain sheet is capped at on a
/// 640 phone, and 160 is well past cruel. Nothing here should overflow at any
/// of them, and both answers should stay on screen.
void main() {
  Widget wrap(Widget sheet, double height) => MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(height: height, width: 360, child: sheet),
      ),
    ),
  );

  /// Renders [sheet] in [height] and fails on an overflow or a lost button.
  Future<void> expectAnswerable(
    WidgetTester tester,
    Widget sheet,
    double height, {
    required String decline,
    required String accept,
  }) async {
    await tester.pumpWidget(wrap(sheet, height));
    await tester.pumpAndSettle();

    expect(
      tester.takeException(),
      isNull,
      reason: 'overflowed with ${height.toInt()} logical pixels to work in',
    );

    for (final label in [decline, accept]) {
      final button = find.text(label);
      expect(
        button,
        findsOneWidget,
        reason: '"$label" went missing at $height',
      );
      final rect = tester.getRect(button);
      // Inside the sheet it was given, not merely laid out somewhere. A button
      // painted past the bottom edge is one nobody can press.
      expect(
        rect.bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(Scaffold)).bottom),
        reason: '"$label" is off the bottom at $height',
      );
    }
  }

  for (final height in [640.0, 360.0, 225.0, 160.0]) {
    testWidgets('the analytics question is answerable in $height', (
      tester,
    ) async {
      await expectAnswerable(
        tester,
        AnalyticsConsentSheet(onAllow: () {}, onDecline: () {}),
        height,
        decline: 'No thanks',
        accept: 'Allow',
      );
    });

    testWidgets('the haptic offer is answerable in $height', (tester) async {
      await expectAnswerable(
        tester,
        HapticCueSheet(onEnable: () {}, onSkip: () {}),
        height,
        decline: 'Not now',
        accept: 'Turn it on',
      );
    });
  }
}
