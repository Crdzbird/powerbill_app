import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// One figure in the month summary: a caption, a price, and either the day it
/// belongs to or the unit.
class SummaryMetric extends StatelessWidget {
  const SummaryMetric({
    required this.label,
    required this.value,
    this.day,
    super.key,
  });

  final String label;
  final Decimal? value;

  /// The day this metric refers to, when it names one.
  final String? day;
  @override
  Widget build(BuildContext context) {
    final date = day?.asCalendarDate;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          // Never 0.00000 for a month with no data — an em dash instead.
          value?.preciseIn(context) ?? '-',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: value != null && value! < Decimal.zero
                ? context.colorScheme.tertiary
                : null,
          ),
        ),
        Text(
          date == null
              ? TextAmountNoTax.defaultUnit
              : DateFormat.MMMd(
                  context.locale.toLanguageTag(),
                ).format(date),
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
