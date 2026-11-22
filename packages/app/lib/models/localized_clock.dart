import 'package:intl/intl.dart';

final _clock = RegExp(r'^(\d{1,2}):(\d{2})$');

/// A wall-clock time published as `HH:mm`, written the way [locale] writes
/// times: `14:00` in Spanish, `2:00 PM` in English.
///
/// Only the writing changes. The text is read as a bare hour and minute and
/// written back as one, never placed in a zone, so a Madrid 14:00 stays
/// 14:00 whatever zone the phone is set to.
///
/// Anything that is not `HH:mm` comes back as it was, and so does every time
/// when the locale's date data has not been loaded, which is the case in a
/// background isolate that never built a widget.
String localizedClock(String text, String locale) {
  final match = _clock.firstMatch(text.trim());
  if (match == null) return text;
  final time = DateTime(2000, 1, 1, int.parse(match[1]!), int.parse(match[2]!));
  try {
    return DateFormat.jm(locale).format(time);
  } on Exception {
    return text;
  }
}

/// The hour [time] falls on, as a chart axis writes it in [locale]: `4 AM`
/// where the language counts in twelve hours, `4:00` where it counts in
/// twenty-four.
String hourTick(DateTime time, String locale) {
  final twelveHour = DateFormat.jm(locale).pattern?.contains('a') ?? false;
  final format = twelveHour ? DateFormat.j(locale) : DateFormat.Hm(locale);
  return format.format(time);
}
