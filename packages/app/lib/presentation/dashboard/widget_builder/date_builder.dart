import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/current_time.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/widgets/held_still.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// The tariff day in the app bar.
///
/// Tapping it opens the history calendar. It used to open a bare date picker,
/// which showed only which days existed — the calendar shows what each day
/// actually cost, which is the thing anyone opening it wants to know.
class DateBuilder extends StatelessWidget {
  const DateBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() => CurrentTime.shimmer(),
          PowerbillError() => HeldStill(
            still: true,
            child: CurrentTime.shimmer(),
          ),
          PowerbillLoaded() => CurrentTime.time(
            // The day the rows themselves declare, not "now" — those differ
            // whenever the user is browsing another day.
            localDate: state.localDate ?? '',
            onTextTap: () => bContext.push(PowerbillRoutes.history.path),
          ),
        };
      },
    );
  }
}
