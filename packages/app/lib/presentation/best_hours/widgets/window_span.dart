import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/localized_number.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Formats a window's length as a short `2h` / `1.5h` string.
String formatSpan(BuildContext context, Duration span) {
  final hours = Decimal.fromInt(span.inMinutes) / Decimal.fromInt(60);
  final text = hours.toDecimal(scaleOnInfinitePrecision: 1);
  return context.l10n.durationHours(
    localizedTrimmed(text, 1, localeTagOf(context)),
  );
}
