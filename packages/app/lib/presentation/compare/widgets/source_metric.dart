import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

/// One aggregate of a source's day: cheapest, average or priciest.
///
/// Three decimals, like every figure in the app that is not the hourly list.
/// It used to print the server's own five-decimal rendering, unit and symbol
/// included, nine times down the screen, which is how a comparison comes to
/// read as a table of digits. The unit sits small under the average only:
/// the three share it, and nine copies of `EUR/kWh` were a third of the card.
///
/// A dash for "not published", never zero: a missing day is not free power.
class SourceMetric extends StatelessWidget {
  const SourceMetric({
    required this.label,
    required this.value,
    required this.unit,
    this.emphasised = false,
    super.key,
  });

  final String label;
  final Decimal? value;
  final String unit;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    final quiet = context.colorScheme.onSurfaceVariant;
    final figure = emphasised
        ? context.textTheme.titleLarge
        : context.textTheme.titleMedium;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(color: quiet),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value == null ? '-' : value.roundedIn(context).ltrIsolated,
            style: figure?.copyWith(
              fontWeight: emphasised ? FontWeight.w800 : FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: value != null && value < Decimal.zero
                  ? context.colorScheme.tertiary
                  : null,
            ),
          ),
        ),
        if (value != null && emphasised)
          Text(
            unit,
            style: context.textTheme.labelSmall?.copyWith(color: quiet),
          ),
      ],
    );
  }
}
