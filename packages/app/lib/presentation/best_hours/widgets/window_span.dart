import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Formats a window's length as a short `2h` / `1.5h` string.
String formatSpan(BuildContext context, Duration span) {
  final hours = span.inMinutes / 60;
  final text = hours == hours.roundToDouble()
      ? hours.toStringAsFixed(0)
      : hours.toStringAsFixed(1);
  return context.l10n.durationHours(text);
}
