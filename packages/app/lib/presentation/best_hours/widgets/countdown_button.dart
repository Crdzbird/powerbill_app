import 'dart:async';

import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_labels.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Puts this window on the lock screen, counting down.
///
/// Absent rather than disabled where there is nothing to put it on: Android,
/// iOS before 16.2, and anywhere Live Activities have been turned off. A
/// button that cannot do anything is worse than no button.
class CountdownButton extends StatelessWidget {
  const CountdownButton({
    required this.window,
    required this.appliance,
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownStatus>(
      builder: (bContext, status) {
        if (!status.supported) return const SizedBox.shrink();
        return PlatformTextButton(
          onPressed: () => _toggle(bContext),
          child: Text(
            status.showing
                ? bContext.l10n.countdownStop
                : bContext.l10n.countdownStart,
          ),
        );
      },
    );
  }

  void _toggle(BuildContext context) {
    final l10n = context.l10n;
    unawaited(
      context.read<CountdownCubit>().toggle(
        // Resolved here, where there is a context. Everything the lock screen
        // shows is drawn by an extension that cannot look up a word.
        title: l10n.alertCheapestWindowTitle,
        appliance: appliance.label(context),
        unit: TextAmountNoTax.defaultUnit,
        price: window.averageWithTax.preciseIn(context),
        waiting: l10n.countdownWaiting,
        running: l10n.countdownRunning,
        startsAt: window.startsAt,
        endsAt: window.endsAt,
      ),
    );
  }
}
