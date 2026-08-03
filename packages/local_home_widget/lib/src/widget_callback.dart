import 'dart:async';

import 'package:home_widget/home_widget.dart';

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
  await HomeWidget.registerInteractivityCallback(callback);
}
