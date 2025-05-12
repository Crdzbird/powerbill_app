import 'package:fl_chart/fl_chart.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

extension PowerbillListTransformer on List<PowerbillEntity> {
  List<FlSpot> toFlSpots() {
    if (isEmpty) return [];
    final flList = List<FlSpot>.empty(growable: true);
    for (final entity in this) {
      final start = entity.start.hour + entity.start.minute / 60.0;
      final end =
          entity.end.hour == 0
              ? 24.0
              : entity.end.hour + entity.end.minute / 60.0;
      flList
        ..add(FlSpot(start, entity.amount))
        ..add(FlSpot(end, entity.amount));
    }
    return flList;
  }
}
