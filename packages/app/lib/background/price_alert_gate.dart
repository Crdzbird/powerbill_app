import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/other_day_alerts.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Books the price alerts every time a day of prices lands.
///
/// Without this the alerts are booked only by a Settings switch, which means
/// they work for the day they are switched on and never again. Worse, a switch
/// turned on in the evening books nothing at all: every moment worth
/// announcing has already passed, and the planner correctly refuses to fire
/// late.
///
/// From the tree rather than from inside `PowerbillCubit`, because the
/// notification text has to be localised and a cubit has no context. Injecting
/// a resolved `AppLocalizations` at construction would go stale the moment
/// someone changed language, and the alert would arrive in the language they
/// left.
class PriceAlertGate extends StatefulWidget {
  /// Wraps [child] and books what it loads.
  const PriceAlertGate({required this.child, super.key});

  /// The dashboard underneath.
  final Widget child;

  @override
  State<PriceAlertGate> createState() => _PriceAlertGateState();
}

class _PriceAlertGateState extends State<PriceAlertGate> {
  @override
  void initState() {
    super.initState();
    // A cached day is emitted before this listener exists, so the state that
    // is already there has to be read once. After the first frame, because
    // reading a cubit during initState is reading it mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _book(context, context.read<PowerbillCubit>().state);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PowerbillCubit, PowerbillState>(
      // Only when the day itself changed. `checkCurrentTariff` re-emits the
      // same list on every tick to move the "now" marker, and asking the OS
      // for its pending list once a minute to conclude that nothing moved is
      // work for nothing.
      listenWhen: (previous, current) =>
          current is PowerbillLoaded &&
          (previous is! PowerbillLoaded ||
              !identical(previous.powerbills, current.powerbills)),
      listener: _book,
      child: widget.child,
    );
  }

  /// Books [state], if it is a day.
  ///
  /// Fire and forget, and safe to run twice: the scheduler reconciles against
  /// what the OS already holds, so the post-frame read and the first listener
  /// call landing on the same day costs one query and no rebooking.
  void _book(BuildContext context, PowerbillState state) {
    if (state is! PowerbillLoaded) return;
    context.read<PriceAlertsCubit>().rebook(
      prices: state.powerbills,
      l10n: context.l10n,
    );
  }
}
