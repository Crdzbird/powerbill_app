import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/widget_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/widgets/marquee_text.dart';

class TextAmountNoTax extends StatelessWidget {
  const TextAmountNoTax({
    super.key,
    double amount = 0.0,
    String currency = '€/kWh',
    bool shimmer = false,
    TextStyle? style,
  }) : _amount = amount,
       _shimmer = shimmer,
       _currency = currency,
       _style = style;

  factory TextAmountNoTax.shimmer() => const TextAmountNoTax(shimmer: true);
  factory TextAmountNoTax.amount({
    required double amount,
    String currency = '€/kWh',
    TextStyle? style,
  }) => TextAmountNoTax(amount: amount, currency: currency, style: style);
  final double _amount;
  final String _currency;
  final bool _shimmer;
  final TextStyle? _style;

  @override
  Widget build(BuildContext context) {
    if (_shimmer) {
      return MarqueeText(
        child: Text(
          context.l10n.zero(_currency),
          style:
              _style ??
              context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
          textAlign: TextAlign.center,
        ).shimmer(context),
      );
    }
    return MarqueeText(
      child: Text(
        context.l10n.costWithTaxExempt(_amount, _currency),
        style:
            _style ??
            context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
