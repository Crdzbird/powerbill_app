import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:onesignal_notify/onesignal_notify.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  final temporal = OnesignalNotify();
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };
  temporal.init(DartEnvs().onesignalApiKey);
  await temporal.disableRequestPermission();
  await temporal.registerLowestTag();

  Bloc.observer = const AppBlocObserver();
  runApp(await builder());
}
