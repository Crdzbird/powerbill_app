import 'dart:async';

import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The switch for tomorrow's prices landing.
///
/// Under the four that are about today, because it is about a different day
/// and arrives at a different time: the evening, once, rather than at a moment
/// worth acting on.
class TomorrowAlertTile extends StatelessWidget {
  const TomorrowAlertTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceAlertsCubit, PriceAlertsState>(
      builder: (bContext, state) => SwitchListTile.adaptive(
        title: Text(
          bContext.l10n.alertTomorrowSwitch,
          style: bContext.textTheme.bodyMedium,
        ),
        subtitle: Text(
          bContext.l10n.alertTomorrowHint,
          style: bContext.textTheme.labelMedium,
        ),
        value: state.tomorrow,
        onChanged: (value) => unawaited(
          bContext.read<PriceAlertsCubit>().changeTomorrow(enabled: value),
        ),
        applyCupertinoTheme: bContext.isApple,
      ),
    );
  }
}
