import 'dart:async';

import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:app/presentation/best_hours/widgets/countdown_button.dart';
import 'package:app/presentation/best_hours/widgets/share_plan_button.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What can be done about the recommended window.
///
/// Two things, and they are the whole difference between a page that tells you
/// a price and an app that is part of a household: put it on the lock screen,
/// and say afterwards that you actually did it.
class WindowActions extends StatelessWidget {
  const WindowActions({
    required this.window,
    required this.appliance,
    required this.saving,
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;

  /// What the day's worst slot would have added, as the card worked it out.
  final Decimal? saving;

  @override
  Widget build(BuildContext context) {
    // Wrapped, not a Row. Three labelled actions do not fit across a 390pt
    // phone in English and are further from fitting in German, where "Track on
    // lock screen" is "Auf dem Sperrbildschirm verfolgen". A Row overflowed by
    // 41 pixels on an iPhone 17 Pro; this puts what does not fit on a second
    // line instead, at any text scale and in any of the thirteen languages.
    return Wrap(
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: PowerbillSpacing.space2,
      children: [
        BlocBuilder<RunsCubit, List<ApplianceRun>>(
          builder: (bContext, _) => _RanIt(
            recorded: bContext.read<RunsCubit>().has(
              appliance: appliance,
              window: window,
            ),
            onPressed: () => _record(bContext),
          ),
        ),
        CountdownButton(window: window, appliance: appliance),
        SharePlanButton(
          window: window,
          appliance: appliance,
          saving: saving,
        ),
      ],
    );
  }

  void _record(BuildContext context) {
    unawaited(
      context.read<RunsCubit>().record(
        appliance: appliance,
        window: window,
        saving: saving,
      ),
    );
  }
}

/// The button that records a run, and stops offering once it has.
///
/// Inert rather than gone afterwards, so the screen says what was recorded
/// instead of quietly losing the control that recorded it. The same wash
/// checked four times is still one wash.
class _RanIt extends StatelessWidget {
  const _RanIt({required this.recorded, required this.onPressed});

  final bool recorded;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return PlatformTextButton(
      onPressed: recorded ? null : onPressed,
      icon: Icon(
        recorded ? Icons.check_circle : Icons.play_circle_outline,
        size: 18,
      ),
      child: Text(recorded ? context.l10n.ranItDone : context.l10n.ranIt),
    );
  }
}
