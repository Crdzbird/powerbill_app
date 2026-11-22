import 'dart:async';

import 'package:app/background/price_alert_threshold.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The price the threshold alert watches for, and two buttons to move it.
///
/// A stepper rather than a text field: the figure is a five-decimal price in a
/// narrow range, and somebody choosing a price to wait for is comparing it
/// against the number on the dashboard rather than knowing it in advance.
class ThresholdStepper extends StatelessWidget {
  const ThresholdStepper({required this.value, super.key});

  /// The chosen figure, tax included, exactly as it is stored.
  final Decimal value;

  @override
  Widget build(BuildContext context) {
    final step = PriceAlertThreshold.step;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space4,
        0,
        PowerbillSpacing.space4,
        PowerbillSpacing.space3,
      ),
      child: Row(
        children: [
          _Move(
            icon: Icons.remove,
            label: context.l10n.alertThresholdDecrease,
            onPressed: value > PriceAlertThreshold.minimum
                ? () => _set(context, value - step)
                : null,
          ),
          Expanded(
            child: Text(
              // The unit travels with the number as one run, so bidi cannot
              // order it as kWh/€ in Arabic.
              context.l10n.costRenderedWithTax(
                '${value.preciseIn(context)} ${TextAmountNoTax.defaultUnit}'
                    .ltrIsolated,
              ),
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          _Move(
            icon: Icons.add,
            label: context.l10n.alertThresholdIncrease,
            onPressed: value < PriceAlertThreshold.maximum
                ? () => _set(context, value + step)
                : null,
          ),
        ],
      ),
    );
  }
}

/// Records [to] and lets the cubit rebook. Started, not awaited: a stepper
/// that waited for a database read before repainting would feel broken.
void _set(BuildContext context, Decimal to) {
  unawaited(
    context.read<PriceAlertsCubit>().changeThreshold(to, l10n: context.l10n),
  );
}

/// One end of the stepper. Null [onPressed] is the end of the range.
class _Move extends StatelessWidget {
  const _Move({required this.icon, required this.label, this.onPressed});

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => PlatformIconButton(
    tooltip: label,
    enabled: onPressed != null,
    onPressed: onPressed,
    child: Icon(icon, semanticLabel: label),
  );
}
