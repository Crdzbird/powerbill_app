import 'package:intl/intl.dart';

extension DatetimeExtension on DateTime {
  DateTime toUtcTime() {
    return DateTime.utc(year, month, day, hour, minute, second);
  }

  DateTime toUtcNoTime() {
    return DateTime.utc(year, month, day);
  }

  DateTime toLocale({bool isUtc = false}) {
    return DateTime.fromMillisecondsSinceEpoch(
      millisecondsSinceEpoch,
      isUtc: isUtc,
    );
  }

  String custom({String dateFormat = 'yyyy-MM-dd HH:mm:ss'}) =>
      DateFormat(dateFormat).format(this);
}
