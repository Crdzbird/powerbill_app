import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

/// One aggregate of a source's day — cheapest, average or priciest.
///
/// Prefers the server's own rendering of the number, which arrives with the
/// currency symbol and the unit already in it. That is why the unit line
/// underneath disappears when a label is present: printing it twice is how a
/// price ends up reading `0,13208 €/kWh €/kWh`.
class SourceMetric extends StatelessWidget {
  const SourceMetric({
    required this.label,
    required this.value,
    required this.unit,
    this.emphasised = false,
    this.valueLabel = '',
    super.key,
  });

  final String label;
  final Decimal? value;
  final String unit;

  /// The server's rendering of [value], symbol and unit included. Empty when
  /// there was no value to render, and on a response cached before the field
  /// existed.
  final String valueLabel;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final isNegative = value != null && value! < Decimal.zero;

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
        // Scaled to fit rather than wrapped. The label carries its own unit,
        // so the emphasised metric is now wide enough to break across two
        // lines in a third of a 390pt card — and `0.17569 €/` above `kWh`
        // reads as a broken number rather than a long one.
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            // The server's rendering when there is one. An em dash for "not
            // published", never 0.00000 and never a bare "€/kWh".
            valueLabel.isNotEmpty ? valueLabel : value.asPriceOr('—'),
            // The whole string is a number and a unit, so the run is fenced at
            // the widget rather than inside a sentence.
            textDirection: TextDirection.ltr,
            style:
                (emphasised
                        ? context.textTheme.titleMedium
                        : context.textTheme.bodyMedium)
                    ?.copyWith(
                      fontWeight: emphasised
                          ? FontWeight.w700
                          : FontWeight.w500,
                      // Negative wholesale prices are real information, so they
                      // are called out rather than clamped away.
                      color: isNegative ? context.colorScheme.tertiary : null,
                    ),
          ),
        ),
        if (valueLabel.isEmpty && value != null)
          Text(
            unit,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
