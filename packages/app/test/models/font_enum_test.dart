import 'package:flutter_test/flutter_test.dart';
import 'package:local_font/local_font.dart';

void main() {
  test('a reader who picked Segoe UI gets Selawik in its place', () {
    expect(FontEnum.fromId('SegoeUI'), FontEnum.selawik);
  });

  test('every font reads back from the id it is stored as', () {
    for (final font in FontEnum.values) {
      expect(FontEnum.fromId(font.font), font);
    }
  });

  test('no stored choice is the default font', () {
    expect(FontEnum.fromId(''), FontEnum.kansas);
  });
}
