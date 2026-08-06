import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/widgets/marquee_text.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The price of an interval, excluding VAT.
///
/// Takes a [Decimal], never a `double` — see `PriceFormatting`.
class TextAmountNoTax extends StatelessWidget {
  const TextAmountNoTax({
    super.key,
    Decimal? amount,
    String currency = defaultUnit,
    String label = '',
    bool shimmer = false,
    TextStyle? style,
  }) : _amount = amount,
       _label = label,
       _shimmer = shimmer,
       _currency = currency,
       _style = style;

  factory TextAmountNoTax.shimmer() => const TextAmountNoTax(shimmer: true);

  factory TextAmountNoTax.amount({
    required Decimal amount,
    String currency = defaultUnit,
    String label = '',
    TextStyle? style,
  }) => TextAmountNoTax(
    amount: amount,
    currency: currency,
    label: label,
    style: style,
  );

  /// The unit shown next to a price.
  ///
  /// Taken from `GET /api/sources` (`unit`, consistently `"EUR/kWh"`) or
  /// hard-coded here. The row-level `currency` field is deliberately ignored:
  /// it is `"eur"` for the API-backed sources and `"€/kWh"` for the scraped
  /// one, a known backend inconsistency.
  static const defaultUnit = '€/kWh';

  final Decimal? _amount;

  /// The API's `amount_label` — this price already rendered for the language
  /// the app asked for, symbol and unit included.
  ///
  /// Preferred over formatting [_amount] here: the server renders the same
  /// value elsewhere and two formatters drift, which reads as a bug in the
  /// data rather than a difference in code. Empty on a row cached before the
  /// field existed, and on a null price — the first falls back to formatting.
  final String _label;
  final String _currency;
  final bool _shimmer;
  final TextStyle? _style;

  @override
  Widget build(BuildContext context) {
    final style =
        _style ??
        context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          // Tabular figures so a column of prices stays aligned on the
          // decimal point instead of shifting as the digits change.
          fontFeatures: const [FontFeature.tabularFigures()],
        );

    if (_shimmer) {
      return MarqueeText(
        child: Text(
          context.l10n.zero(_currency),
          style: style,
          textAlign: TextAlign.center,
        ).shimmer(context),
      );
    }
    return MarqueeText(
      child: Text(
        // One run either way: the server's label already carries its unit,
        // and the fallback has the unit appended before fencing. Two separate
        // runs get reordered by an Arabic paragraph.
        context.l10n.costRenderedNoTax(
          _label.isNotEmpty
              ? _label.ltrIsolated
              : "${_amount.asPriceOr('—')} $_currency".ltrIsolated,
        ),
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }
}
