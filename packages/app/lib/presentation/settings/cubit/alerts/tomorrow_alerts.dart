import 'package:app/background/tomorrow_alert.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The half of the alerts section that is about tomorrow.
///
/// Its own file rather than another method on the cubit, which is at the size
/// this repository budgets for a source file. Only what does not emit lives
/// here: `emit` is protected and an extension cannot reach it, which is why
/// the switch itself stayed behind.
extension TomorrowAlerts on PriceAlertsCubit {
  /// Announces tomorrow's cheapest hour, when the evening fetch lands it.
  ///
  /// Nothing is emitted: no switch moved. The prices are read here rather than
  /// passed in, for the same reason the switches read them, and an empty
  /// answer is silence rather than a notification about nothing.
  @awaitNotRequired
  Future<void> announceTomorrow({required AppLocalizations l10n}) async {
    final day = await repository.currentTariffDay();
    await scheduler.tomorrow.announce(
      prices: await repository.getPowerbillByDate(day.nextDay),
      l10n: l10n,
    );
  }
}
