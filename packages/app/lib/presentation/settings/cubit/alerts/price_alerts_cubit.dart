import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/background/price_alert_threshold.dart';
import 'package:app/background/tomorrow_switch.dart';
import 'package:app/background/weekly_digest.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Which price alerts are switched on, and at what price.
///
/// Holds them together rather than one cubit each: they are one section of one
/// screen and share a scheduler. The broadcast switches only change state, and
/// the topic sync follows it; the threshold switch also rebooks the day.
final class PriceAlertsCubit extends Cubit<PriceAlertsState> {
  PriceAlertsCubit(this.scheduler, this.repository)
    : super(
        PriceAlertsState(
          switches: {
            for (final kind in PriceAlertKind.values)
              kind: scheduler.isOn(kind),
          },
          threshold: scheduler.threshold,
          tomorrow: scheduler.tomorrowOn,
          weekly: scheduler.weekly.isOn,
        ),
      );

  /// Reachable by the extension in `other_day_alerts.dart`. Private would
  /// mean a longer file or a second cubit over the same two objects.
  final PriceAlertScheduler scheduler;

  /// Where the day comes from when something changes.
  final PowerbillRepository repository;

  /// Turns [kind] on or off.
  ///
  /// A broadcast kind asks for permission when turned on and is otherwise left
  /// to the topic sync. The threshold kind rebooks the day straight away, from
  /// the cache rather than the dashboard's cubit, which Settings is not under.
  Future<void> change(
    PriceAlertKind kind, {
    required bool enabled,
    required AppLocalizations l10n,
  }) async {
    if (state.isOn(kind) == enabled) return;
    await scheduler.setOn(kind, enabled: enabled);
    emit(state.withSwitch(kind, enabled: enabled));
    if (kind.alertKind.isBroadcast) return await _permit(enabled: enabled);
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

  /// Turns tomorrow's cheapest hour on or off. A broadcast, like [change].
  Future<void> changeTomorrow({required bool enabled}) async {
    if (state.tomorrow == enabled) return;
    await scheduler.setTomorrowOn(enabled: enabled);
    emit(state.withTomorrow(enabled: enabled));
    await _permit(enabled: enabled);
  }

  /// Turns the Sunday summary on or off. Nothing is rebooked: it is shown on
  /// the evening rather than scheduled for a moment.
  Future<void> changeWeekly({required bool enabled}) async {
    if (state.weekly == enabled) return;
    await scheduler.weekly.setOn(enabled: enabled);
    emit(state.withWeekly(enabled: enabled));
  }

  /// Asks for permission when a switch is turned on, so a pushed alert is not
  /// dropped by the OS. The answer changes nothing here.
  Future<void> _permit({required bool enabled}) async {
    if (enabled) await scheduler.notifications.ensurePermitted();
  }

  /// The current tariff day, from the cache only. An empty answer is safe:
  /// the scheduler leaves every booking alone when handed no prices.
  Future<List<PowerbillEntity>> _today() async =>
      await repository.getPowerbillByDate(await repository.currentTariffDay());
}
