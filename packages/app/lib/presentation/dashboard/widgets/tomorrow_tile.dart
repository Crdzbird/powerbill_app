import 'package:app/models/day_against.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/period_range.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/whole_number.dart';
import 'package:app/presentation/dashboard/widgets/day_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Whether tomorrow is worth waiting for.
///
/// The day-ahead prices are published the evening before, so for a few hours
/// every day this app knows something about tomorrow that the reader does
/// not, and nothing on the first screen ever said it. The average, and which
/// way it sits against today's, is the answer to "should I put this off?".
///
/// Before the prices are out it says when they will be, which is itself the
/// answer to "is there anything to know yet?" and keeps the tile's place so
/// the screen does not reflow at a quarter past eight.
final class TomorrowTile extends StatelessWidget {
  /// Compares [tomorrow] against [today].
  const TomorrowTile({required this.today, required this.tomorrow, super.key});

  /// The day on screen.
  final List<PowerbillEntity> today;

  /// The day after it, empty until it is published.
  final List<PowerbillEntity> tomorrow;

  /// When the day-ahead prices are published in Spain, near enough.
  static const TimeOfDay published = TimeOfDay(hour: 20, minute: 15);

  @override
  Widget build(BuildContext context) {
    final comparison = compareDays(today, tomorrow);
    if (comparison == null) {
      final time = MaterialLocalizations.of(context).formatTimeOfDay(
        published,
        alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
      );
      return DayTile(
        label: context.l10n.tomorrowBadge,
        value: context.l10n.tomorrowPendingValue(time),
        detail: context.l10n.tomorrowPendingDetail,
      );
    }

    final meaning = _meaning(context, comparison.percent);
    final band = meaning.band;
    return DayTile(
      label: context.l10n.tomorrowAverageLabel,
      value: comparison.average.roundedIn(context).ltrIsolated,
      detail: meaning.detail,
      glyph: band?.glyph,
      glyphColour: band == null ? null : PricePositioning.of(context)(band),
    );
  }

  /// What the change means, and the band glyph that says it without colour.
  ///
  /// A percent either way counts as level: a day-ahead average a cent away
  /// from today's is not a reason to wait.
  ({String detail, PriceBand? band}) _meaning(
    BuildContext context,
    int? percent,
  ) => switch (percent) {
    null => (
      detail: context.l10n.tomorrowCheapestAt(
        tomorrow.cheapestBill?.rangeIn(context) ?? '',
      ),
      band: null,
    ),
    final change when change.abs() <= 1 => (
      detail: context.l10n.tomorrowLevel,
      band: PriceBand.average,
    ),
    final change when change < 0 => (
      detail: context.l10n.tomorrowBelow((-change).wholeIn(context)),
      band: PriceBand.cheap,
    ),
    final change => (
      detail: context.l10n.tomorrowAbove(change.wholeIn(context)),
      band: PriceBand.above,
    ),
  };
}
