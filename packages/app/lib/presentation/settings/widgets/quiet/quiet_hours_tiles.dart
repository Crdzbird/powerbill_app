import 'dart:async';

import 'package:app/models/alerts/quiet_hours.dart';
import 'package:app/presentation/settings/cubit/quiet/quiet_hours_cubit.dart';
import 'package:app/presentation/settings/widgets/quiet/quiet_time_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The quiet hours switch, and the two times it runs between while it is on.
class QuietHoursTiles extends StatelessWidget {
  /// Creates the tiles.
  const QuietHoursTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuietHoursCubit, QuietHours>(
      builder: (bContext, hours) {
        final cubit = bContext.read<QuietHoursCubit>();
        return Column(
          children: [
            SwitchListTile.adaptive(
              title: Text(
                bContext.l10n.quietHoursTitle,
                style: bContext.textTheme.bodyMedium,
              ),
              subtitle: Text(
                bContext.l10n.quietHoursHint,
                style: bContext.textTheme.labelMedium,
              ),
              value: hours.enabled,
              onChanged: (enabled) =>
                  unawaited(cubit.changeEnabled(enabled: enabled)),
              applyCupertinoTheme: bContext.isApple,
            ),
            if (hours.enabled) ...[
              QuietTimeTile(
                label: bContext.l10n.quietHoursFrom,
                minutes: hours.start,
                onChanged: cubit.changeStart,
              ),
              QuietTimeTile(
                label: bContext.l10n.quietHoursUntil,
                minutes: hours.end,
                onChanged: cubit.changeEnd,
              ),
            ],
          ],
        );
      },
    );
  }
}
