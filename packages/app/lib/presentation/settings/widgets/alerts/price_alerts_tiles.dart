import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// One switch per price alert.
///
/// These replace the server's topic list. Two of those three topics never
/// fired, and the app had no way to know which, so the list offered switches
/// that did nothing. All three are worked out on the device now, from prices
/// already in the cache, which is also why they keep working on a phone that
/// never receives a push.
class PriceAlertsTiles extends StatelessWidget {
  const PriceAlertsTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceAlertsCubit, Map<PriceAlertKind, bool>>(
      builder: (bContext, switches) => Column(
        children: [
          for (final kind in PriceAlertKind.values)
            SwitchListTile.adaptive(
              title: Text(
                _title(kind, bContext.l10n),
                style: bContext.textTheme.bodyMedium,
              ),
              subtitle: Text(
                _body(kind, bContext.l10n),
                style: bContext.textTheme.labelMedium,
              ),
              value: switches[kind] ?? false,
              onChanged: (value) => _change(bContext, kind, enabled: value),
              applyCupertinoTheme: bContext.isApple,
            ),
        ],
      ),
    );
  }

  /// Hands the day's prices to the cubit so the change takes effect now.
  ///
  /// Read from the dashboard's cubit rather than fetched: the prices are
  /// already loaded by the time anyone reaches Settings, and asking the network
  /// again to answer a switch would be slower and no more correct. An empty
  /// list is fine; it books nothing and the next fetch will.
  void _change(
    BuildContext context,
    PriceAlertKind kind, {
    required bool enabled,
  }) {
    final state = context.read<PowerbillCubit>().state;
    unawaited(
      context.read<PriceAlertsCubit>().change(
        kind,
        enabled: enabled,
        prices: state is PowerbillLoaded ? state.powerbills : const [],
        l10n: context.l10n,
      ),
    );
  }

  String _title(PriceAlertKind kind, AppLocalizations l10n) => switch (kind) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourTitle,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowTitle,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeTitle,
  };

  String _body(PriceAlertKind kind, AppLocalizations l10n) => switch (kind) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourBody,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowBody,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeBody,
  };
}
