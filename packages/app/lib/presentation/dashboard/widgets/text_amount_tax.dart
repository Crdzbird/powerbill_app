import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/widgets/marquee_text.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The price of an interval, including VAT.
///
/// Takes the **pre-tax** [Decimal] and applies VAT itself, exactly, so the
/// taxed figure is always consistent with the untaxed one beside it.
class TextAmountTax extends StatelessWidget {
  const TextAmountTax({
    super.key,
    Decimal? amount,
    String currency = TextAmountNoTax.defaultUnit,
    bool shimmer = false,
    TextStyle? style,
  }) : _amount = amount,
       _shimmer = shimmer,
       _currency = currency,
       _style = style;

  factory TextAmountTax.shimmer() => const TextAmountTax(shimmer: true);

  factory TextAmountTax.amount({
    required Decimal amount,
    String currency = TextAmountNoTax.defaultUnit,
    TextStyle? style,
  }) => TextAmountTax(amount: amount, currency: currency, style: style);

  /// The price *before* VAT. VAT is applied at render time.
  final Decimal? _amount;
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
        // Number and unit fenced as one run. Isolating only the number left
        // the unit a separate run, which bidi then ordered against the Arabic
        // paragraph — `€/kWh` rendered as `kWh/€`.
        context.l10n.costRenderedWithTax(
          '${_amount?.withIva.asPrice ?? '—'} $_currency'.ltrIsolated,
        ),
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }
}
