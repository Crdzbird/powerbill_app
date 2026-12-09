import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:app/presentation/widgets/held_still.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Feeds [TrendGrid] the day on screen.
///
/// Three places draw the hourly list: the sheet a phone drags up over the
/// chart, the column a tablet puts beside it, and the sheet the dashboard's
/// own curve opens. Each had its own copy of this switch, which is three
/// places to forget the shimmer in.
final class TrendGridBuilder extends StatelessWidget {
  const TrendGridBuilder({this.scrollController, this.glass = true, super.key});

  /// The controller a draggable sheet drives its list with, or null where the
  /// list scrolls on its own.
  final ScrollController? scrollController;

  /// Whether the list may render as glass; see `TrendGrid`.
  final bool glass;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) => switch (state) {
        PowerbillLoading() || PowerbillError() => HeldStill(
          still: state is PowerbillError,
          child: TrendGrid.shimmer(
            scrollController: scrollController,
            glass: glass,
          ),
        ),
        PowerbillLoaded() => TrendGrid(
          powerbills: state.powerbills,
          scrollController: scrollController,
          glass: glass,
        ),
      },
    );
  }
}
