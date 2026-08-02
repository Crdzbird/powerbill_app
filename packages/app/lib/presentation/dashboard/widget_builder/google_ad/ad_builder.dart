import 'dart:async';

import 'package:app/presentation/dashboard/cubit/ad/google_ads_cubit.dart';
import 'package:app/presentation/dashboard/widget_builder/google_ad/google_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';

class AdBuilder extends StatelessWidget {
  const AdBuilder({super.key, GoogleAdsCubit? googleAdsCubit})
    : _googleAdsCubit = googleAdsCubit,
      super();

  final GoogleAdsCubit? _googleAdsCubit;

  @override
  Widget build(BuildContext context) {
    final cubit =
        _googleAdsCubit ?? GoogleAdsCubit(context.read<GoogleAdsDatasource>());
    // Fire-and-forget: the widget renders its loading state immediately and
    // the cubit emits once the ad SDK is ready.
    unawaited(cubit.init());
    return BlocProvider.value(value: cubit, child: const GoogleAdWidget());
  }
}
