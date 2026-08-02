import 'package:decimal/decimal.dart';
import 'package:local_home_widget/src/widget_payload.dart';
import 'package:local_home_widget/src/widget_slot.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The pieces of a priced interval this package needs, so it does not depend
/// on the database or the API model to build a payload.
typedef IntervalInput = ({
  DateTime startsAt,
  DateTime endsAt,
  String label,
  String amount,
  Decimal value,
});

/// Turns a tariff day into the payload the widgets render.
abstract final class WidgetPayloadBuilder {
  /// Builds the payload for [day].
  ///
  /// Every slot is banded against this day and no other. A price is only
  /// cheap or dear relative to the day it sits in, so a widget showing
  /// "cheap" against last week's spread would be telling the user to run the
  /// washing machine on the strength of a comparison nobody made.
  ///
  /// Returns a payload with no slots when [intervals] is empty, rather than
  /// null: the widget needs to be told there is nothing for today, which is
  /// different from never having been told anything.
  static WidgetPayload build({
    required String day,
    required String unit,
    required List<IntervalInput> intervals,
    required DateTime updatedAt,
  }) {
    final ordered = [...intervals]
      ..sort((a, b) => a.startsAt.compareTo(b.startsAt));

    return WidgetPayload(
      tariffDay: day,
      unit: unit,
      updatedAt: updatedAt.millisecondsSinceEpoch,
      slots: [
        for (final interval in ordered)
          WidgetSlot(
            // toUtc() changes the representation, never the instant, and
            // guarantees the stored number means what the widget assumes.
            startsAt: interval.startsAt.toUtc().millisecondsSinceEpoch,
            endsAt: interval.endsAt.toUtc().millisecondsSinceEpoch,
            label: interval.label,
            amount: interval.amount,
            band: _bandOf(interval, ordered),
          ),
      ],
    );
  }

  static PriceBand _bandOf(
    IntervalInput interval,
    List<IntervalInput> day,
  ) {
    if (day.isEmpty) return PriceBand.average;

    var minimum = day.first.value;
    var maximum = day.first.value;
    var total = Decimal.zero;
    for (final entry in day) {
      if (entry.value < minimum) minimum = entry.value;
      if (entry.value > maximum) maximum = entry.value;
      total += entry.value;
    }
    final average = (total / Decimal.fromInt(day.length)).toDecimal(
      scaleOnInfinitePrecision: 10,
    );

    // Doubles only here, and only to pick a bucket — see `PriceBand.of`. The
    // amount the widget shows is still the exact string.
    return PriceBand.of(
      interval.value.toDouble(),
      min: minimum.toDouble(),
      max: maximum.toDouble(),
      average: average.toDouble(),
    );
  }
}
