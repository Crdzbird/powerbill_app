import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/router/powerbill_screen_enum.dart';
import 'package:power_bill/presentation/splash/cubit/onesignal/onesignal_cubit.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnesignalCubit, OnesignalState>(
      listener: (lContext, state) {
        if (state is OnesignalGranted || state is OnesignalDenied) {
          context.go(PowerbillScreenEnum.dashboard.path);
        }
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              Text('Loading...', style: context.textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }
}
