import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The price of an interval, including VAT.
///
/// Shows the taxed figure the server computed when it sent one, and works it
/// out from the pre-tax price only when it did not.
class TextAmountTax extends StatelessWidget {
  const TextAmountTax({
    super.key,
    this._amount,
    this._taxed,
    this._currency = TextAmountNoTax.defaultUnit,
    this._shimmer = false,
    this._style,
  });

  factory TextAmountTax.shimmer() => const TextAmountTax(shimmer: true);

  factory TextAmountTax.amount({
    required Decimal amount,
    Decimal? taxed,
    String currency = TextAmountNoTax.defaultUnit,
    TextStyle? style,
  }) => TextAmountTax(
    amount: amount,
    taxed: taxed,
    currency: currency,
    style: style,
  );

  /// The price *before* VAT, and the taxed figure the server sent for it.
  ///
  /// The server's figure wins where there is one. The fallback multiplies by a
  /// rate this app has written down, which is right until the day Spanish
  /// electricity VAT moves by decree, as it has several times; on that day
  /// every price on this screen would be wrong until a new build shipped. The
  /// fallback is still needed for rows cached before the API sent the pair.
  final Decimal? _amount;
  final Decimal? _taxed;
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
          '${_figure(context)} $_currency'.ltrIsolated,
        ),
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }

  String _figure(BuildContext context) =>
      (_taxed ?? _amount?.withIva)?.preciseIn(context) ?? '-';
}
