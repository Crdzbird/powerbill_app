import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Formats a window's length as a short `2h` / `1.5h` string.
String formatSpan(BuildContext context, Duration span) {
  final hours = span.inMinutes / 60;
  final text = hours == hours.roundToDouble()
      ? hours.toStringAsFixed(0)
      : hours.toStringAsFixed(1);
  return context.l10n.durationHours(text);
}

/// The headline recommendation.
class BestWindowCard extends StatelessWidget {
  const BestWindowCard({
    required PriceWindow window,
    required AppliancePreset preset,
    required Decimal? saving,
    required bool showTomorrowBadge,
    super.key,
  }) : _window = window,
       _preset = preset,
       _saving = saving,
       _showTomorrowBadge = showTomorrowBadge;

  final PriceWindow _window;
  final AppliancePreset _preset;
  final Decimal? _saving;
  final bool _showTomorrowBadge;

  @override
  Widget build(BuildContext context) {
    final saving = _saving;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: context.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    // The window's own pre-rendered wall clock, printed as-is.
                    context.l10n.recommendedSlot(_window.startLabel),
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                if (_showTomorrowBadge)
                  Chip(
                    label: Text(context.l10n.tomorrowBadge),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            Text(
              '${context.l10n.slotRange(_window.startLabel, _window.endLabel)}'
              '  ·  ${formatSpan(context, _window.span)}',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
            const Divider(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.averagePriceLabel,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.onPrimaryContainer,
                  ),
                ),
                Flexible(
                  child: Text(
                    context.l10n.costWithTaxExempt(
                      _window.averagePrice.asPrice,
                      TextAmountNoTax.defaultUnit,
                    ),
                    textAlign: TextAlign.end,
                    style: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.estimatedCost(
                    _window.costFor(_preset.watts).asPrice,
                  ),
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
            Text(
              context.l10n.assumesPower('${_preset.watts}'),
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onPrimaryContainer.withValues(
                  alpha: 0.7,
                ),
              ),
            ),
            // Only shown when there is a real difference to report; a flat day
            // yields zero and claiming a saving would be noise.
            if (saving != null && saving > Decimal.zero)
              Text(
                context.l10n.savingVersusWorst(saving.asPrice),
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            // Real and worth calling out: the wholesale series goes below zero
            // when Spanish solar output is high.
            if (_window.hasNegativePrice)
              Row(
                spacing: 6,
                children: [
                  Icon(
                    Icons.trending_down,
                    size: 16,
                    color: context.colorScheme.onPrimaryContainer,
                  ),
                  Expanded(
                    child: Text(
                      context.l10n.paidToUse,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
