import 'dart:async';
import 'dart:developer';

import 'package:app/background/widget_refresh.dart';
import 'package:bloc/bloc.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (DartEnvs().debug) {
      log('onChange(${bloc.runtimeType}, $change)');
    }
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    if (DartEnvs().debug) {
      log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    }
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  if (DartEnvs().debug) {
    FlutterError.onError = (details) {
      log(details.exceptionAsString(), stackTrace: details.stack);
    };
  }
  Bloc.observer = const AppBlocObserver();
  // Registered once at startup, not at the call site that needs it: this
  // hands Flutter a callback handle it can look up from a background isolate
  // later, when the home-screen widget's day has run out and there is no app
  // running to ask.
  await registerWidgetCallback(refreshWidgetInBackground);
  // Before the first frame, because the alternative is a white flash the
  // first time a glass bar appears while its shaders compile. Never throws —
  // a device that cannot compile them loses the effect, not the app.
  await GlassRuntime.initialize();
  runApp(GlassRuntime.wrap(child: await builder()));
}
