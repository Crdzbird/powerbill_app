import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  group('the store', () {
    test('stops offering a token before it expires', () {
      // A token that passes the check and expires mid-flight comes back as a
      // rejection, which is what attaching it was meant to avoid.
      var now = DateTime(2026, 8, 4, 12);
      final store = AttestStore(clock: () => now)
        ..save(const AttestToken(token: 't', expiresIn: Duration(seconds: 40)));

      expect(store.token, 't');
      now = now.add(const Duration(seconds: 20));
      expect(store.token, isNull, reason: 'inside the safety margin');
    });

    test('refuses a token that is already useless', () {
      final store = AttestStore()
        ..save(const AttestToken(token: '', expiresIn: Duration(minutes: 5)));

      expect(store.token, isNull);
    });
  });
}
