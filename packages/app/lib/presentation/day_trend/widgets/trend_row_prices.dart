import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/day_trend/widgets/trend_figure.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The two figures at the end of an hour's row.
///
/// What you actually pay first and in the band's colour, with the pre-tax
/// figure under it: the one nobody is billed for sits below and quieter
/// rather than beside it and equal.
final class TrendRowPrices extends StatelessWidget {
  const TrendRowPrices({required this.bill, required this.colour, super.key});

  /// The hour being priced.
  final PowerbillEntity bill;

  /// The band's colour, resolved once by the row.
  final Color colour;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: 5,
    children: [
      TrendFigure(
        price: bill.valueWithTax ?? bill.value.withIva,
        style: context.textTheme.labelMedium?.copyWith(
          color: colour,
          fontWeight: FontWeight.w700,
        ),
      ),
      TrendFigure(
        price: bill.value,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}
