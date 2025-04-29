import 'package:intl/intl.dart';

extension DatetimeExtension on DateTime {
  DateTime toUtcTime() {
    return DateTime.utc(year, month, day, hour, minute, second);
  }

  DateTime toUtcNoTime() {
    return DateTime.utc(year, month, day);
  }

  DateTime toLocal() {
    return DateTime.fromMillisecondsSinceEpoch(millisecondsSinceEpoch);
  }

  String custom({String dateFormat = 'yyyy-MM-dd HH:mm:ss'}) =>
      DateFormat(dateFormat).format(this);
}
