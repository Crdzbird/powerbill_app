import 'package:flutter/foundation.dart';

enum KeyEnum {
  daltonismKey(Key('daltonism')),
  languageKey(Key('language')),
  themeKey(Key('theme')),
  fontKey(Key('font')),
  colorKey(Key('color')),
  gdprKey(Key('gdpr'));

  const KeyEnum(this.key);
  final Key key;
}
