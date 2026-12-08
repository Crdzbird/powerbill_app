import 'package:decimal/decimal.dart';
import 'package:local_home_widget/src/day_range.dart';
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
    Map<String, String> bandLabels = const {},
    String emptyLabel = '',
    String cheapestLabel = '',
    List<IntervalInput> tomorrow = const [],
    String tomorrowDay = '',
    String baseUrl = '',
    String decimalSeparator = '.',
  }) {
    return WidgetPayload(
      tariffDay: day,
      unit: unit,
      updatedAt: updatedAt.millisecondsSinceEpoch,
      bandLabels: bandLabels,
      emptyLabel: emptyLabel,
      cheapestLabel: cheapestLabel,
      tomorrowDay: tomorrow.isEmpty ? '' : tomorrowDay,
      // Banded against its own day, never against today's spread. A price is
      // only cheap relative to the day it sits in, and tomorrow's range is
      // routinely a different shape from today's.
      tomorrow: _slots(tomorrow),
      baseUrl: baseUrl,
      decimalSeparator: decimalSeparator,
      slots: _slots(intervals),
    );
  }

  /// One day of intervals, banded against itself.
  static List<WidgetSlot> _slots(List<IntervalInput> intervals) {
    final ordered = [...intervals]
      ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final range = ordered.isEmpty ? null : DayRange.of(ordered);

    return [
      for (final interval in ordered)
        WidgetSlot(
          // toUtc() changes the representation, never the instant, and
          // guarantees the stored number means what the widget assumes.
          startsAt: interval.startsAt.toUtc().millisecondsSinceEpoch,
          endsAt: interval.endsAt.toUtc().millisecondsSinceEpoch,
          label: interval.label,
          amount: interval.amount,
          band: range?.bandFor(interval.value.toDouble()) ?? PriceBand.average,
          heightPercent:
              range?.heightFor(interval.value.toDouble()) ??
              DayRange.minimumBar,
        ),
    ];
  }
}
