import 'package:app/background/price_alert_scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Which price alerts are switched on.
///
/// Holds the three together rather than one cubit each: they are one section
/// of one screen, they share a scheduler, and switching any of them has the
/// same consequence, which is that the day's bookings have to be redone.
final class PriceAlertsCubit extends Cubit<Map<PriceAlertKind, bool>> {
  PriceAlertsCubit(this._scheduler)
    : super({
        for (final kind in PriceAlertKind.values) kind: _scheduler.isOn(kind),
      });

  final PriceAlertScheduler _scheduler;

  /// Turns [kind] on or off and rebooks the day.
  ///
  /// [prices] and [l10n] come from the caller because this cubit has neither.
  /// Rebooking immediately is the difference between a switch that means
  /// something today and one that waits for the next fetch: someone who turns
  /// on the cheapest-hour alert at nine in the morning should get it at two,
  /// not tomorrow.
  Future<void> change(
    PriceAlertKind kind, {
    required bool enabled,
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
  }) async {
    if (state[kind] == enabled) return;
    await _scheduler.setOn(kind, enabled: enabled);
    emit({...state, kind: enabled});
    await _scheduler.reschedule(prices: prices, l10n: l10n);
  }
}
