import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard price as one sentence, for a screen reader.
///
/// Read from the widgets themselves it arrives as four stops — the period, the
/// taxed price, the untaxed price, the verdict — which is four swipes to learn
/// one fact, with the number spoken twice before the part that says whether it
/// is any good. This says the price once and then what it means.
///
/// The pre-tax figure is left out on purpose. It is the smaller of two numbers
/// that differ only by VAT, and hearing both is how you end up unsure which
/// one you were told.
String spokenPrice(
  BuildContext context,
  Decimal amount,
  PriceBand band,
) => context.l10n.a11yPriceNow(
  context.l10n.costWithTax(
    amount.withIva.asPrice,
    TextAmountNoTax.defaultUnit,
  ),
  _spokenBand(context, band),
);

/// The band as a phrase rather than a glyph.
///
/// `▲▲` is meaningless read aloud, and "top" on its own says nothing about
/// price, so each band gets wording that finishes the sentence.
String _spokenBand(BuildContext context, PriceBand band) => switch (band) {
  PriceBand.cheap => context.l10n.a11yBandCheap,
  PriceBand.average => context.l10n.a11yBandAverage,
  PriceBand.above => context.l10n.a11yBandAbove,
  PriceBand.top => context.l10n.a11yBandTop,
};
