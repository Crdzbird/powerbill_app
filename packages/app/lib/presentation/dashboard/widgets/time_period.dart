import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/widgets/marquee_text.dart';
import 'package:flutter/material.dart';

/// The wall-clock range of an interval, e.g. `12-13h`.
///
/// ## Takes a pre-rendered [String], not two [DateTime]s
///
/// This used to take `from`/`to` as [DateTime] and format them with `intl`,
/// which formats in the *device's* zone. On a phone set to London a Madrid
/// 12:00-13:00 tariff rendered as 11-12h — wrong for the user's bill.
///
/// The API now ships `hour_label` (and `local_start_time`/`local_end_time`)
/// already rendered in the publication zone, so the correct thing to do is
/// print the string verbatim. It also handles the wholesale series, whose
/// label is `"00:00-00:15"` rather than an hour — which is why this must not
/// try to parse it.
class TimePeriod extends StatelessWidget {
  const TimePeriod({
    super.key,
    String label = '',
    bool shimmer = false,
    TextStyle? style,
  }) : _label = label,
       _shimmer = shimmer,
       _style = style;

  factory TimePeriod.shimmer() => const TimePeriod(shimmer: true);

  /// Renders [label] — an already-formatted range such as `12-13h`.
  factory TimePeriod.period({required String label, TextStyle? style}) =>
      TimePeriod(label: label, style: style);

  final String _label;
  final bool _shimmer;
  final TextStyle? _style;

  @override
  Widget build(BuildContext context) {
    final style =
        _style ??
        context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700);

    return MarqueeText(
      child: Text(
        _shimmer || _label.isEmpty ? '--:--' : _label,
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }
}
