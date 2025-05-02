import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';
import 'package:power_bill/presentation/dashboard/cubit/ad/google_ads_cubit.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/google_ad/google_ad_widget.dart';

class AdBuilder extends StatelessWidget {
  const AdBuilder({super.key, GoogleAdsCubit? googleAdsCubit})
    : _googleAdsCubit = googleAdsCubit,
      super();

  final GoogleAdsCubit? _googleAdsCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value:
          (_googleAdsCubit ??
                GoogleAdsCubit(context.read<GoogleAdsDatasource>()))
            ..init(),
      child: const GoogleAdWidget(),
    );
  }
}
