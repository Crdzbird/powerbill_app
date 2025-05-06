import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/widget_extension.dart';
import 'package:power_bill/presentation/dashboard/cubit/ad/google_ads_cubit.dart';

class GoogleAdWidget extends StatelessWidget {
  const GoogleAdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GoogleAdsCubit>().showAd(
        context.width.truncate(),
        isIos: context.isApple,
        androidAdUnitId: DartEnvs().androidAdUnitId,
        iosAdUnitId: DartEnvs().iosAdUnitId,
      );
    });
    return SizedBox(
      width: context.isPortrait ? context.width : context.width * .3,
      height: context.isApple ? 50 : 60,
      child: BlocBuilder<GoogleAdsCubit, GoogleAdsState>(
        builder: (bContext, state) {
          return switch (state) {
            AdLoading() => Container(
              width: context.width,
              height: context.isApple ? 50 : 60,
              decoration: BoxDecoration(
                color: context.theme.colorScheme.primary,
              ),
            ).shimmer(context),
            AdLoaded() => AdWidget(ad: state.bannerAd),
            AdFailure() => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}

// keytool -list -v -keystore /Users/crdzbird/flutterApps/power_bill/packages/app/android/keystore.jks -alias powerbill
