import 'package:extensive_extensions/extensive_extensions.dart';

part 'local_timer_datasource.dart';

final class LocalTimer extends LocalTimerDatasource {
  @override
  Stream<DateTime> watchTimer(int ticks, {bool noUtc = false}) {
    return Stream.periodic(
      Duration(seconds: ticks),
      (x) => noUtc ? DateTime.now().toUtcTime() : DateTime.now(),
    );
  }
}
