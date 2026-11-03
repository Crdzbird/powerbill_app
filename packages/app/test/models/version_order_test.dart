@TestOn('vm')
library;

import 'package:app/models/extensions/version_order.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('comparing version names', () {
    test('a higher segment is newer wherever it sits', () {
      expect('1.2.4'.isNewerThan('1.2.3'), isTrue);
      expect('1.3.0'.isNewerThan('1.2.9'), isTrue);
      expect('2.0.0'.isNewerThan('1.9.9'), isTrue);
      expect('1.2.3'.isNewerThan('1.2.4'), isFalse);
    });

    test('the same release is not newer than itself', () {
      expect('1.2.3'.isNewerThan('1.2.3'), isFalse);
    });

    test('a missing segment reads as zero', () {
      expect('1.2'.isNewerThan('1.2.0'), isFalse);
      expect('1.2.0'.isNewerThan('1.2'), isFalse);
      expect('1.2.1'.isNewerThan('1.2'), isTrue);
    });

    test('ten is after nine, which string order gets wrong', () {
      expect('1.10.0'.isNewerThan('1.9.0'), isTrue);
      expect('1.9.0'.isNewerThan('1.10.0'), isFalse);
    });

    test('build metadata does not make a release newer', () {
      expect('1.2.3+45'.isNewerThan('1.2.3'), isFalse);
      expect('1.2.3-rc1'.isNewerThan('1.2.3'), isFalse);
      expect('1.2.4+1'.isNewerThan('1.2.3+99'), isTrue);
    });

    test('nothing to compare is not a newer version', () {
      expect(''.isNewerThan('1.2.3'), isFalse);
      expect('1.2.3'.isNewerThan(''), isFalse);
      expect('not a version'.isNewerThan('1.2.3'), isFalse);
    });
  });
}
