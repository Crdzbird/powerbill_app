import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:power_bill/presentation/gdpr/gdpr_view.dart';
import 'package:power_bill/presentation/settings/cubit/gdpr/gdpr_cubit.dart';

class GdprScreen extends StatelessWidget {
  const GdprScreen({super.key, GdprCubit? gdprCubit})
    : _gdprCubit = gdprCubit,
      super();

  final GdprCubit? _gdprCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _gdprCubit ?? GdprCubit(context.read<GdprLocalDatasource>()),
      child: const GdprView(),
    );
  }
}
