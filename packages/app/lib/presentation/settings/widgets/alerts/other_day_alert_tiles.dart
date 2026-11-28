import 'dart:async';

import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The two switches that are not about today.
///
/// Under the four that are, because they arrive at different times: one pushed
/// the evening tomorrow's prices are published, one worked out on the phone on
/// a Sunday evening.
class OtherDayAlertTiles extends StatelessWidget {
  const OtherDayAlertTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceAlertsCubit, PriceAlertsState>(
      builder: (bContext, state) => Column(
        children: [
          _Tile(
            title: bContext.l10n.alertTomorrowSwitch,
            subtitle: bContext.l10n.alertTomorrowHint,
            value: state.tomorrow,
            onChanged: bContext.read<PriceAlertsCubit>().changeTomorrow,
          ),
          _Tile(
            title: bContext.l10n.digestSwitch,
            subtitle: bContext.l10n.digestHint,
            value: state.weekly,
            onChanged: bContext.read<PriceAlertsCubit>().changeWeekly,
          ),
        ],
      ),
    );
  }
}

/// One switch, so the two above read as a pair rather than a copy.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final Future<void> Function({required bool enabled}) onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(title, style: context.textTheme.bodyMedium),
      subtitle: Text(subtitle, style: context.textTheme.labelMedium),
      value: value,
      onChanged: (enabled) => unawaited(onChanged(enabled: enabled)),
      applyCupertinoTheme: context.isApple,
    );
  }
}
