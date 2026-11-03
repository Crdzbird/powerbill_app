import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widget_builder/current_band.dart';
import 'package:app/presentation/dashboard/widgets/band_wash.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Feeds [BandWash] the colour of the hour on screen.
///
/// Rebuilds only when the band changes, not on every state the cubit emits,
/// so the crossfade runs when there is something to cross to.
final class BandWashBuilder extends StatelessWidget {
  /// Washes [child] in the current band.
  const BandWashBuilder({required this.child, super.key});

  /// The screen.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final band = context.select<PowerbillCubit, PriceBand?>(
      (cubit) => switch (cubit.state) {
        final PowerbillLoaded loaded => currentBandOf(loaded),
        _ => null,
      },
    );
    return BandWash(
      colour: band == null ? null : PricePositioning.of(context)(band),
      child: child,
    );
  }
}
