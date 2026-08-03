import 'dart:async';

import 'package:home_widget/home_widget.dart';
import 'package:local_home_widget/src/home_widget_publisher.dart';

/// Registers [callback] to run in a background isolate when a widget asks the
/// app to do something — on Android, when its own alarm finds the published
/// day has run out.
///
/// Lives here so the `home_widget` plugin stays behind this package's
/// boundary, as the publisher does. Call it once at startup: it hands Flutter
/// a callback handle to look up later, long after this process has gone.
Future<void> registerWidgetCallback(
  FutureOr<void> Function(Uri?) callback,
) async {
  try {
    // The App Group has to be set first. iOS stores the callback handles in
    // that container and refuses to register without knowing which one, and
    // the error it returns is a PlatformException — which, awaited from
    // `main` before `runApp`, means the app never draws a frame. It did
    // exactly that: iOS launched to a splash screen and stayed there.
    await HomeWidget.setAppGroupId(powerbillAppGroupId);
    await HomeWidget.registerInteractivityCallback(callback);
  } on Object {
    // Registration is how the widget refreshes itself without the app. Losing
    // it costs a stale widget; letting it throw here costs the whole app.
    return;
  }
}
