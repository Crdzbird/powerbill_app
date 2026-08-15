/// PowerBill's translated strings.
///
/// The strings live in a package rather than in the app because more than one
/// surface shows them: the app, and anything else built against the same
/// product — a companion widget, a watch face, a second app. A string
/// translated into eighteen locales is worth reusing; a copy of it is not.
library;

export 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
export 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
export 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

export 'src/arb/app_localizations.dart';
export 'src/l10n_extension.dart';
export 'src/localizations_delegates.dart';
