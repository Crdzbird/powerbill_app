import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A price that counts up to itself when it arrives, and across to the next
/// one when the hour turns.
///
/// Both are a real change of value: the first is the screen going from no
/// price to one, the second the tariff moving on. Neither happens more than
/// once an hour, and nothing else makes it move, so a rebuild never replays
/// it.
///
/// Every frame is formatted by the same rounding the settled figure uses, so
/// the digits that tick past are prices this screen could show, in the
/// reader's decimal separator, and the last one is the exact figure rather
/// than a float that happens to round to it. Tabular figures keep the width
/// still while the digits change. Under reduced motion it does not count at
/// all.
final class CountUpPrice extends StatelessWidget {
  /// Counts up to [amount], set in [style].
  const CountUpPrice({required this.amount, this.style, super.key});

  /// The figure to land on, exact.
  final Decimal amount;

  /// How to set it. Tabular figures are added either way.
  final TextStyle? style;

  static const Duration _count = Duration(milliseconds: 900);

  @override
  Widget build(BuildContext context) {
    final target = amount.toDouble();
    final exact = amount.roundedIn(context);
    final tabular = (style ?? const TextStyle()).copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: target),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : _count,
      curve: PowerbillMotion.easeSoft,
      builder: (bContext, value, _) {
        final shown = value == target
            ? exact
            : Decimal.parse(value.toStringAsFixed(3)).roundedIn(bContext);
        return Text(shown.ltrIsolated, style: tabular);
      },
    );
  }
}
