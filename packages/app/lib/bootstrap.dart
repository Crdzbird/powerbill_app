import 'dart:async';

import 'package:app/background/widget_refresh.dart';
import 'package:app/font_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Runs the app built by [builder] once the work it needs is done.
///
/// The widget callback is registered at startup so a background isolate can
/// look it up later, when the home-screen widget's day has run out and no app
/// is running. The glass shaders are warmed before the first frame to avoid a
/// white flash the first time a glass bar appears, and only on iOS, the one
/// platform that draws glass. Both run at once rather than one after another.
/// The bundled fonts' licences are registered for the licences page.
Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  registerFontLicenses();
  await Future.wait([
    registerWidgetCallback(refreshWidgetInBackground),
    if (defaultTargetPlatform == TargetPlatform.iOS) GlassRuntime.initialize(),
  ]);
  runApp(GlassRuntime.wrap(child: await builder()));
}
