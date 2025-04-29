part of 'local_timer.dart';

sealed class LocalTimerDatasource {
  Stream<DateTime> watchTimer(int ticks, {bool noUtc = false});
}
