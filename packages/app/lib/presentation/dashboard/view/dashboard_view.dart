import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/responsive/responsive_dashboard.dart';
import 'package:app/presentation/dashboard/widget_builder/date_builder.dart';
import 'package:app/presentation/dashboard/widgets/date_timer.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/widgets/platform_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: PlatformIconButton(
          tooltip: context.l10n.update,
          child: const Icon(Icons.refresh),
          onPressed: () =>
              context.read<PowerbillCubit>().fetchPowerbills(refresh: true),
        ),
        centerTitle: true,
        flexibleSpace: Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: DateTimer(
            onTick: (current) =>
                context.read<PowerbillCubit>().checkCurrentTariff(current),
          ),
        ),
        title: const DateBuilder(),
        actions: [
          PlatformIconButton(
            tooltip: context.l10n.history,
            child: const Icon(Icons.calendar_month),
            onPressed: () =>
                context.push(PowerbillRoutes.history.path),
          ),
          PlatformIconButton(
            tooltip: context.l10n.settings,
            child: const Icon(Icons.settings),
            // push, not go: settings is a top-level route, so `go` would
            // replace the stack with a single entry and Android's back
            // gesture would exit the app instead of returning here.
            onPressed: () =>
                context.push(PowerbillRoutes.settings.path),
          ),
        ],
      ),
      body: const ResponsiveDashboard(),
    );
  }
}
