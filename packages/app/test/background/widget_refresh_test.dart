@TestOn('vm')
library;

import 'dart:io';

import 'package:app/background/widget_refresh.dart';
import 'package:flutter_test/flutter_test.dart';

/// The background refresh spans two languages: Kotlin decides when to wake
/// Dart, Dart decides whether it was asked for something it recognises. The
/// two agree on a string, and nothing about a mismatched string fails loudly —
/// the widget would simply never refresh, on a schedule nobody is watching.
void main() {
  File kotlin(String name) => File(
    'android/app/src/main/kotlin/ni/devotion/powerbill/$name',
  );

  group('the wake-up contract', () {
    test('Kotlin broadcasts the host Dart answers to', () {
      final source = kotlin('WidgetRefreshScheduler.kt').readAsStringSync();
      final declared = RegExp(
        r'REFRESH_HOST\s*=\s*"([^"]+)"',
      ).firstMatch(source)?.group(1);

      expect(
        declared,
        isNotNull,
        reason: 'REFRESH_HOST has gone from the scheduler',
      );
      expect(
        declared,
        widgetRefreshHost,
        reason: 'Kotlin would wake Dart with a host it ignores',
      );
    });

    test('the receiver Kotlin targets is the one the manifest declares', () {
      // The plugin ships the class but no manifest entry, so a broadcast to an
      // undeclared receiver goes nowhere — silently.
      final source = kotlin('WidgetRefreshScheduler.kt').readAsStringSync();
      final target = RegExp(
        r'BACKGROUND_RECEIVER\s*=\s*\n?\s*"([^"]+)"',
      ).firstMatch(source)?.group(1);
      final manifest = File(
        'android/app/src/main/AndroidManifest.xml',
      ).readAsStringSync();

      expect(target, isNotNull);
      expect(
        manifest,
        contains('android:name="$target"'),
        reason: 'the receiver is broadcast to but never declared',
      );
    });

    test('the package is read at runtime, not hardcoded', () {
      // Development and staging carry `.dev` and `.stg` suffixes; a fixed
      // component name resolves to nothing on both.
      final source = kotlin('WidgetRefreshScheduler.kt').readAsStringSync();
      expect(
        source,
        contains('ComponentName(context.packageName'),
        reason: 'a hardcoded package silently breaks the flavoured builds',
      );
    });
  });

  group('being woken', () {
    test('ignores a URI meant for something else', () async {
      // Guarded before anything is opened, so this touches no database and no
      // network — which is exactly why it can be asserted here at all.
      await expectLater(
        refreshWidgetInBackground(Uri.parse('powerbill://some-other-action')),
        completes,
      );
    });
  });
}
