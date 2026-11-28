import 'dart:async';

import 'package:app/background/widget_refresh.dart';
import 'package:flutter/widgets.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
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
