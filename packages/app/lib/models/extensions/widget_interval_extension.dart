import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Turns stored intervals into what the home-screen widget package needs.
///
/// The mapping lives here rather than in `local_home_widget` so that package
/// stays free of the database: it takes plain values and knows nothing about
/// how they were persisted.
extension WidgetIntervalExtension on List<PowerbillEntity> {
  /// This day, as widget payload input.
  List<IntervalInput> get asWidgetIntervals => [
    for (final powerbill in this)
      (
        startsAt: powerbill.startsAt,
        endsAt: powerbill.endsAt,
        // The publisher's own label, carried through unchanged, so the widget
        // shows the same hour the app does on a phone in any timezone.
        label: powerbill.displayRange,
        amount: powerbill.amount,
        value: powerbill.value,
      ),
  ];
}

/// Handing a whole day to the home-screen widgets.
extension PublishDayExtension on WidgetPublisher {
  /// Publishes [powerbills] as the tariff day [day].
  ///
  /// Never throws. There is no launcher on every platform, no widget on every
  /// home screen, and no reason for either to take the dashboard down with
  /// them — a stale widget is a smaller problem than a screen that will not
  /// open.
  Future<void> publishDay(
    String day,
    List<PowerbillEntity> powerbills, {
    required AppLocalizations l10n,
  }) async {
    try {
      await publish(
        WidgetPayloadBuilder.build(
          day: day,
          unit: TextAmountNoTax.defaultUnit,
          updatedAt: DateTime.now(),
          intervals: powerbills.asWidgetIntervals,
          // Translated here because the widget cannot translate: it renders
          // in the launcher's process, or in an extension, with no access to
          // the app's localisations.
          bandLabels: {
            PriceBand.cheap.name: l10n.bandCheap,
            PriceBand.average.name: l10n.bandAverage,
            PriceBand.above.name: l10n.bandAbove,
            PriceBand.top.name: l10n.bandTop,
          },
          emptyLabel: l10n.widgetNoData,
          // Read by the Siri answer, not by the widget.
          cheapestLabel: l10n.widgetCheapestToday,
          // So the iOS extension can fetch the next day itself.
          baseUrl: DartEnvs().baseUrl,
        ),
      );
    } on Object {
      return;
    }
  }
}
