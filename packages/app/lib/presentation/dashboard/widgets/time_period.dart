import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/widgets/marquee_text.dart';

class TimePeriod extends StatelessWidget {
  TimePeriod({
    super.key,
    DateTime? from,
    DateTime? to,
    bool shimmer = false,
    TextStyle? style,
  }) : _from = from ?? DateTime.now(),
       _to = to ?? DateTime.now(),
       _shimmer = shimmer,
       _style = style;

  factory TimePeriod.shimmer() => TimePeriod(shimmer: true);
  factory TimePeriod.period({
    required DateTime from,
    required DateTime to,
    TextStyle? style,
  }) => TimePeriod(from: from, to: to, style: style);
  final DateTime _from;
  final DateTime _to;
  final bool _shimmer;
  final TextStyle? _style;

  @override
  Widget build(BuildContext context) {
    if (_shimmer) {
      return MarqueeText(
        child: Text(
          context.l10n.from(_from, _to),
          style:
              _style ??
              context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
          textAlign: TextAlign.center,
        ),
      );
    }
    return MarqueeText(
      child: Text(
        context.l10n.from(_from, _to),
        style:
            _style ??
            context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
