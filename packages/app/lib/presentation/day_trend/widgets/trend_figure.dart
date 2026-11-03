import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

/// One price in the hourly list, at full precision and with nothing attached.
///
/// Five decimals, because the list is the place in the app where precision
/// belongs: the dashboard rounds to three for a figure set large, and the
/// difference between two hours of a flat morning can live in the fourth.
///
/// Tabular figures, so a column of twenty-four of them lines up on the
/// decimal point instead of shifting as the digits change.
final class TrendFigure extends StatelessWidget {
  /// Creates the figure.
  const TrendFigure({required this.price, this.style, super.key});

  /// The exact price to render.
  final Decimal price;

  /// How to set it. The caller decides, because the taxed figure and the one
  /// under it are deliberately not the same weight.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Text(
    price.preciseIn(context).ltrIsolated,
    maxLines: 1,
    style: style?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );
}
