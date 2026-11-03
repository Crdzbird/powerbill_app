import 'package:flutter/foundation.dart';

enum KeyEnum {
  daltonismKey(Key('daltonism')),
  languageKey(Key('language')),
  themeKey(Key('theme')),
  fontKey(Key('font')),
  colorKey(Key('color')),
  gdprKey(Key('gdpr')),
  datePickerKey(Key('datePicker')),
  analyticsConsentKey(Key('analyticsConsent')),
  hapticCueKey(Key('hapticCue')),
  addWidgetKey(Key('addWidget')),
  applianceEditorKey(Key('applianceEditor')),
  contractKey(Key('contract')),
  priceSeriesKey(Key('priceSeries')),
  dayPricesKey(Key('dayPrices')),
  updateKey(Key('update'));

  const KeyEnum(this.key);
  final Key key;
}
