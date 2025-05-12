import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/router/powerbill_screen_enum.dart';

class CurrentTime extends StatelessWidget {
  CurrentTime({super.key, DateTime? time, bool shimmer = false})
    : _time = time ?? DateTime.now(),
      _shimmer = shimmer;

  factory CurrentTime.shimmer() => CurrentTime(shimmer: true);
  factory CurrentTime.time({required DateTime time}) => CurrentTime(time: time);
  final DateTime _time;
  final bool _shimmer;

  @override
  Widget build(BuildContext context) {
    if (_shimmer) {
      return Text(
        context.l10n.today(_time),
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      );
    }
    return GestureDetector(
      onTap: () => context.go(PowerbillScreenEnum.dayTrend.path),
      child: Text(
        context.l10n.today(_time),
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
