import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/cubit/tomorrow/tomorrow_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Provides [TomorrowCubit] to the dashboard and keeps it following today.
///
/// It looks once on creation, because the dashboard is often built over a
/// state that has already loaded and a listener only hears what comes after.
final class TomorrowScope extends StatelessWidget {
  /// Scopes tomorrow's prices to [child].
  const TomorrowScope({required this.child, super.key});

  /// The dashboard.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (cContext) => TomorrowCubit(
        cContext.read<PowerbillRepository>(),
      )..follow(cContext.read<PowerbillCubit>().state),
      child: BlocListener<PowerbillCubit, PowerbillState>(
        listener: (lContext, state) =>
            lContext.read<TomorrowCubit>().follow(state),
        child: child,
      ),
    );
  }
}
