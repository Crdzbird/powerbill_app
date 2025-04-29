import 'package:flutter/material.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/extensions/widget_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

class TextAmountNoTax extends StatelessWidget {
  const TextAmountNoTax({
    super.key,
    double amount = 0.0,
    String currency = '€/kWh',
    bool shimmer = false,
  }) : _amount = amount,
       _shimmer = shimmer,
       _currency = currency;

  factory TextAmountNoTax.shimmer() => const TextAmountNoTax(shimmer: true);
  factory TextAmountNoTax.amount({
    required double amount,
    String currency = '€/kWh',
  }) => TextAmountNoTax(amount: amount, currency: currency);
  final double _amount;
  final String _currency;
  final bool _shimmer;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child:
          _shimmer
              ? Text(
                context.l10n.zero(_currency),
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ).shimmer(context)
              : Text(
                context.l10n.costWithTaxExempt(_amount, _currency),
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
    );
  }
}
