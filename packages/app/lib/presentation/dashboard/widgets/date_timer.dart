import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class DateTimer extends StatelessWidget {
  const DateTimer({super.key, ValueSetter<DateTime>? onTick})
    : _onTick = onTick;
  final ValueSetter<DateTime>? _onTick;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DateTime>(
      stream: context.read<LocalTimerDatasource>().watchTimer(1, noUtc: true),
      builder: (bContext, snapshot) {
        if (!snapshot.hasData) {
          return Text(
            context.l10n.dayWithTime(DateTime.now()),
            style: context.textTheme.labelSmall,
          ).shimmer(bContext);
        }
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _onTick?.call(snapshot.data!),
        );
        return SelectableText(
          context.l10n.dayWithTime(snapshot.data!),
          style: context.textTheme.labelSmall,
        );
      },
    );
  }
}
