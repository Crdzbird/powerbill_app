import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:power_bill/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:power_bill/presentation/settings/widgets/gdpr/gdpr_tile.dart';

class GdprBuilder extends StatelessWidget {
  const GdprBuilder({super.key, GdprCubit? gdprCubit})
    : _gdprCubit = gdprCubit,
      super();

  final GdprCubit? _gdprCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _gdprCubit ?? GdprCubit(context.read<GdprLocalDatasource>()),
      child: const GdprTile(),
    );
  }
}
