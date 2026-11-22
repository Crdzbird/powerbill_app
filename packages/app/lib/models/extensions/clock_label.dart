import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/localized_clock.dart';
import 'package:flutter/widgets.dart';

/// A published `HH:mm` time, written the way the language on screen writes
/// times. See `localizedClock`.
extension ClockLabel on String {
  /// This time in the locale on screen, or this text if it is not a time.
  String clockIn(BuildContext context) =>
      localizedClock(this, localeTagOf(context));
}
