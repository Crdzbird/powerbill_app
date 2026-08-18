import 'package:app/background/price_alert_scheduler.dart';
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
  PriceAlertsCubit(this._scheduler, this._repository)
    : super(
        PriceAlertsState(
          switches: {
            for (final kind in PriceAlertKind.values)
              kind: _scheduler.isOn(kind),
          },
          threshold: _scheduler.threshold,
        ),
      );

  final PriceAlertScheduler _scheduler;

  /// Where the day comes from when something changes.
  final PowerbillRepository _repository;

  /// Turns [kind] on or off and rebooks the day.
  ///
  /// Rebooking immediately is the difference between a switch that means
  /// something today and one that waits for the next fetch: someone who turns
  /// on the cheapest-hour alert at nine in the morning should get it at two,
  /// not tomorrow.
  ///
  /// The prices are read from the cache rather than taken from the dashboard's
  /// cubit. That cubit belongs to the dashboard *route*, and Settings is
  /// pushed over it, so reading it from here threw `ProviderNotFoundException`
  /// on every tap and the switch had never once booked anything. The cache is
  /// the same day it holds, is reachable from any route, and costs a local
  /// read.
  Future<void> change(
    PriceAlertKind kind, {
    required bool enabled,
    required AppLocalizations l10n,
  }) async {
    if (state.isOn(kind) == enabled) return;
    await _scheduler.setOn(kind, enabled: enabled);
    emit(state.withSwitch(kind, enabled: enabled));
    await _scheduler.reschedule(prices: await _today(), l10n: l10n);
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
    await _scheduler.setThreshold(price);
    if (_scheduler.threshold == state.threshold) return;
    emit(state.withThreshold(_scheduler.threshold));
    await _scheduler.reschedule(prices: await _today(), l10n: l10n);
  }

  /// Books a day that has just landed, for whichever switches are on.
  ///
  /// The switches themselves do not change, so nothing is emitted. This is the
  /// other half of [change]: a switch turned on in the evening books nothing,
  /// because every moment worth announcing is already past, and only the next
  /// day arriving can put that right.
  @awaitNotRequired
  Future<void> rebook({
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
  }) => _scheduler.reschedule(prices: prices, l10n: l10n);

  /// The current tariff day, from the cache only.
  ///
  /// Never the network. An empty answer is safe now that the scheduler leaves
  /// every booking alone when it is handed no prices.
  Future<List<PowerbillEntity>> _today() async =>
      _repository.getPowerbillByDate(await _repository.currentTariffDay());
}
