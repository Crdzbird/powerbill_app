import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/background/price_alert_threshold.dart';
import 'package:app/background/tomorrow_alert.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Which price alerts are switched on, and at what price.
///
/// Holds them together rather than one cubit each: they are one section of one
/// screen, they share a scheduler, and changing any of them has the same
/// consequence, which is that the day's bookings have to be redone.
final class PriceAlertsCubit extends Cubit<PriceAlertsState> {
  PriceAlertsCubit(this.scheduler, this.repository)
    : super(
        PriceAlertsState(
          switches: {
            for (final kind in PriceAlertKind.values)
              kind: scheduler.isOn(kind),
          },
          threshold: scheduler.threshold,
          tomorrow: scheduler.tomorrow.isOn,
        ),
      );

  /// Reachable by the tomorrow half in `tomorrow_alerts.dart`. Private would
  /// mean a longer file or a second cubit over the same two objects.
  final PriceAlertScheduler scheduler;

  /// Where the day comes from when something changes.
  final PowerbillRepository repository;

  /// Turns [kind] on or off and rebooks the day.
  ///
  /// Rebooking immediately is the difference between a switch that means
  /// something today and one that waits for the next fetch: someone who turns
  /// on the cheapest-hour alert at nine in the morning should get it at two,
  /// not tomorrow.
  ///
  /// The prices are read from the cache rather than from the dashboard's
  /// cubit. That cubit belongs to the dashboard *route*, and Settings is
  /// pushed over it, so reading it here threw `ProviderNotFoundException` on
  /// every tap and the switch had never once booked anything. The cache holds
  /// the same day and is reachable from any route.
  Future<void> change(
    PriceAlertKind kind, {
    required bool enabled,
    required AppLocalizations l10n,
  }) async {
    if (state.isOn(kind) == enabled) return;
    await scheduler.setOn(kind, enabled: enabled);
    emit(state.withSwitch(kind, enabled: enabled));
    await scheduler.reschedule(prices: await _today(), l10n: l10n);
  }

  /// Moves the price the threshold alert watches for, and rebooks the day.
  ///
  /// The scheduler is read back rather than trusted, because it clamps what it
  /// is given: a figure from outside the stepper's range comes back as the
  /// nearest one inside it, and the row has to show what was actually kept.
  Future<void> changeThreshold(
    Decimal price, {
    required AppLocalizations l10n,
  }) async {
    await scheduler.setThreshold(price);
    if (scheduler.threshold == state.threshold) return;
    emit(state.withThreshold(scheduler.threshold));
    await scheduler.reschedule(prices: await _today(), l10n: l10n);
  }

  /// Turns the tomorrow announcement on or off. Nothing is rebooked: it is
  /// shown when the prices arrive rather than scheduled for a moment.
  Future<void> changeTomorrow({required bool enabled}) async {
    if (state.tomorrow == enabled) return;
    await scheduler.tomorrow.setOn(enabled: enabled);
    emit(state.withTomorrow(enabled: enabled));
  }

  /// Books a day that has just landed, for whichever switches are on.
  ///
  /// The switches do not change, so nothing is emitted. The other half of
  /// [change]: a switch turned on in the evening books nothing, because every
  /// moment worth announcing is past, and only the next day can put it right.
  @awaitNotRequired
  Future<void> rebook({
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
  }) => scheduler.reschedule(prices: prices, l10n: l10n);

  /// The current tariff day, from the cache only.
  ///
  /// Never the network. An empty answer is safe now that the scheduler leaves
  /// every booking alone when it is handed no prices.
  Future<List<PowerbillEntity>> _today() async =>
      repository.getPowerbillByDate(await repository.currentTariffDay());
}
