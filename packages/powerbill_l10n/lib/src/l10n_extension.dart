import 'package:flutter/widgets.dart';
import 'package:powerbill_l10n/src/arb/app_localizations.dart';

/// Reaches the translated strings from a [BuildContext].
extension AppLocalizationsX on BuildContext {
  /// The strings for the locale in scope.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
