import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/presentation/splash/cubit/onesignal/onesignal_cubit.dart';
import 'package:power_bill/presentation/splash/view/splash_view.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (bpContext) => OnesignalCubit(
            bpContext.read<OneSignalNotifyDatasource>(),
            bpContext.read<DevicePermissionDatasource>(),
          )..init(),
      child: const SplashView(),
    );
  }
}
