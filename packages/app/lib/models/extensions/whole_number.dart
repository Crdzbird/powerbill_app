import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/localized_number.dart';
import 'package:flutter/widgets.dart';

/// A whole number written the way the language on screen groups them, so
/// 2000 W reads as 2,000 W in English and 2.000 W in Spanish.
extension WholeNumber on num {
  /// This number, rounded to a whole one, in the locale on screen.
  String wholeIn(BuildContext context) =>
      localizedWhole(round(), localeTagOf(context));
}
