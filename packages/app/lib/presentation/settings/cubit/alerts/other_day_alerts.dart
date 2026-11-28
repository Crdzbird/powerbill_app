import 'package:app/background/weekly_digest.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The alerts the cubit sends or books without a switch moving.
///
/// Its own file rather than more methods on the cubit, which is at the size
/// this repository budgets for a source file. Only what does not emit lives
/// here: `emit` is protected and an extension cannot reach it, which is why
/// the switches themselves stayed behind.
extension OtherDayAlerts on PriceAlertsCubit {
  /// Sends the weekly summary when a Sunday evening is due one.
  ///
  /// Asked on the same sweep that fetches tomorrow, because that is the one
  /// thing already running on an evening clock. Nothing is emitted: no switch
  /// moved, and the digest is a notification rather than a screen.
  @awaitNotRequired
  Future<void> announceWeekly({
    required AppLocalizations l10n,
    DateTime? now,
  }) async {
    final digest = scheduler.weekly;
    if (!digest.isDue(now ?? DateTime.now())) return;
    await digest.announce(
      today: await repository.currentTariffDay(now: now),
      l10n: l10n,
      now: now,
    );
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
}
