import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DartEnvs is a singleton', () {
    final instance1 = DartEnvs();
    final instance2 = DartEnvs();
    expect(instance1, same(instance2));
  });

  test('a debug build given no URLs resolves to production, emptily', () {
    // The suite runs with no --dart-define at all. That is a config gap, not
    // a crash: release is where it is fatal, and tool/release.sh refuses to
    // build without it.
    expect(DartEnvs().environment, PowerbillEnvironment.production);
    expect(DartEnvs().baseUrl, isEmpty);
  });

  group('the App Store id', () {
    test('is empty when the build did not supply one', () {
      // Empty is meaningful rather than a mistake: with no listing there is
      // nowhere to send anyone, and RateTile skips the store fallback instead
      // of opening the store's "not found" page.
      expect(DartEnvs().appStoreId, isEmpty);
    });
  });
}
