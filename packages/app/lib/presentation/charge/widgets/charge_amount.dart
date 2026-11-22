import 'package:app/models/extensions/clock_label.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A number with a minus and a plus. No keyboard: both figures are read off a
/// charger or a dashboard, not typed to five decimals.
class ChargeAmount extends StatelessWidget {
  const ChargeAmount({
    required this.label,
    required this.value,
    required this.step,
    required this.onChanged,
    super.key,
  });

  final String label;
  final Decimal value;
  final Decimal step;
  final ValueChanged<Decimal> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: context.textTheme.bodyMedium)),
        PlatformIconButton(
          tooltip: context.l10n.alertThresholdDecrease,
          enabled: value > step,
          onPressed: value > step ? () => onChanged(value - step) : null,
          child: const Icon(Icons.remove),
        ),
        Text(
          value.quantityIn(context),
          style: context.textTheme.titleMedium?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        PlatformIconButton(
          tooltip: context.l10n.alertThresholdIncrease,
          onPressed: () => onChanged(value + step),
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

/// When it has to be done by, chosen from the hours themselves.
///
/// The publisher's own wall clock, so no timezone is consulted and no deadline
/// can be picked that the day does not contain.
class ChargeDeadline extends StatelessWidget {
  const ChargeDeadline({required this.state, super.key});

  final ChargeReady state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.l10n.chargeReadyBy,
            style: context.textTheme.bodyMedium,
          ),
        ),
        DropdownButton<DateTime>(
          value: state.deadline,
          items: [
            for (final interval in state.deadlines)
              DropdownMenuItem(
                value: interval.endsAt,
                child: Text(interval.localEndTime.clockIn(context)),
              ),
          ],
          onChanged: (value) =>
              context.read<ChargeCubit>().change(deadline: value),
        ),
      ],
    );
  }
}
