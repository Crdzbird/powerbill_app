import 'package:app/models/extensions/rounded_price.dart';
import 'package:flutter/widgets.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// An interval's hour range, written the way the language on screen writes
/// it when the server sent one for that language.
extension PeriodRange on PowerbillEntity {
  /// This interval's range for the language on screen, or the publisher's
  /// own label when the row was fetched in another language.
  String rangeIn(BuildContext context) => rangeFor(localeTagOf(context));
}
