import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/presentation/dashboard/timer/local_timer.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/extensions/widget_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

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
        return Text(
          context.l10n.dayWithTime(snapshot.data!),
          style: context.textTheme.labelSmall,
        );
      },
    );
  }
}
