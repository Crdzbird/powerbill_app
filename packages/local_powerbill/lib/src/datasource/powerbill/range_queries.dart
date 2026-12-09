import 'package:drift/drift.dart';
import 'package:local_powerbill/src/datasource/powerbill/powerbill_dao.dart';

/// Questions about a span of days that need no rows read back.
extension RangeQueries on PowerbillDao {
  /// Whether anything is cached from [startDate] to [endDate], inclusive.
  ///
  /// Probes for one row rather than loading the span, which for a month of
  /// quarter-hourly prices is close to three thousand rows read only to be
  /// counted. Backed by the `(source_code, local_date)` index when a
  /// [sourceCode] is given.
  Future<bool> hasPowerbillsBetween(
    String startDate,
    String endDate, {
    String? sourceCode,
  }) async {
    final query = selectOnly(powerbills)
      ..addColumns([powerbills.id])
      ..where(powerbills.localDate.isBetweenValues(startDate, endDate))
      ..limit(1);
    if (sourceCode != null) {
      query.where(powerbills.sourceCode.equals(sourceCode));
    }
    return (await query.get()).isNotEmpty;
  }
}
