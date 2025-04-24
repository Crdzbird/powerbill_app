import 'package:floor/floor.dart';

class DateTimeNullConverter extends TypeConverter<DateTime?, int> {
  @override
  DateTime decode(int databaseValue) =>
      DateTime.fromMillisecondsSinceEpoch(databaseValue);

  @override
  int encode(DateTime? value) =>
      value == null ? 0 : value.millisecondsSinceEpoch;
}
