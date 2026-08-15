import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/src/arb/app_localizations.dart';

/// The delegates every surface in this app must pass to its root widget.
///
/// ## Why not `AppLocalizations.localizationsDelegates`
///
/// The generated one is wrong now, and wrong in a way that only shows up at
/// runtime. `flutter gen-l10n` writes its list against
/// `flutter_localizations`, which supplies the *SDK's* `MaterialLocalizations`
/// and `CupertinoLocalizations`. Since the move to `material_ui` and
/// `cupertino_ui`, the widgets look up those packages' own types instead, and
/// the SDK delegate does not satisfy them:
///
///     A MaterialLocalizations delegate that supports the ar locale was not
///     found.
///
/// Every locale, not only Arabic. The four localisation tests caught it; a
/// build would have shipped it, because nothing about the generated list looks
/// wrong until a widget asks it for a string.
///
/// The generator is not going to stop emitting that import while
/// `flutter_localizations` is still an SDK package, so the list lives here
/// instead, next to the exports it belongs with, and every call site uses this
/// rather than the generated one.
///
/// `GlobalWidgetsLocalizations` still comes from `flutter_localizations`:
/// there is no widgets library to split out, and `material_ui` imports it from
/// exactly the same place.
const powerbillLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];
