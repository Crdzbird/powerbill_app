import 'package:app/font_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the Selawik licence is on the licences page', () async {
    registerFontLicenses();

    final entries = await LicenseRegistry.licenses.toList();
    final selawik = entries.where(
      (entry) => entry.packages.contains('Selawik'),
    );

    expect(selawik, hasLength(1));
    final text = selawik.single.paragraphs.map((p) => p.text).join(' ');
    expect(text, contains('SIL Open Font License'));
  });
}
