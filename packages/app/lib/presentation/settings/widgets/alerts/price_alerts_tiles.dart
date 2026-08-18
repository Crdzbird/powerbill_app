import 'dart:async';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:app/presentation/settings/widgets/alerts/other_day_alert_tiles.dart';
import 'package:app/presentation/settings/widgets/alerts/threshold_stepper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// One switch per price alert, and the stepper belonging to one of them.
///
/// These replace the server's topic list. Two of those three topics never
/// fired, and the app had no way to know which, so the list offered switches
/// that did nothing. All four are worked out on the device now, from prices
/// already in the cache, which is also why they keep working on a phone that
/// never receives a push, and why one of them can watch for a price no server
/// has ever been told about.
class PriceAlertsTiles extends StatelessWidget {
  const PriceAlertsTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceAlertsCubit, PriceAlertsState>(
      builder: (bContext, state) => Column(
        children: [
          for (final kind in PriceAlertKind.values) ...[
            SwitchListTile.adaptive(
              title: Text(
                kind.title(bContext.l10n),
                style: bContext.textTheme.bodyMedium,
              ),
              subtitle: Text(
                kind.body(bContext.l10n),
                style: bContext.textTheme.labelMedium,
              ),
              value: state.isOn(kind),
              onChanged: (value) => _change(bContext, kind, enabled: value),
              applyCupertinoTheme: bContext.isApple,
            ),
            // Only under the switch it belongs to, and only while that switch
            // is on: a price to wait for is not worth reading, or space on the
            // screen, when nothing is waiting for it.
            if (kind.isThreshold && state.isOn(kind))
              ThresholdStepper(value: state.threshold),
          ],
          const OtherDayAlertTiles(),
        ],
      ),
    );
  }

  /// Records the switch and lets the cubit rebook the day.
  ///
  /// Only the localisations are passed. They have to be resolved here, because
  /// a notification is written in the reader's language and a cubit has no
  /// context to look one up with. The prices it finds for itself, in the cache.
  void _change(
    BuildContext context,
    PriceAlertKind kind, {
    required bool enabled,
  }) {
    unawaited(
      context.read<PriceAlertsCubit>().change(
        kind,
        enabled: enabled,
        l10n: context.l10n,
      ),
    );
  }
}
