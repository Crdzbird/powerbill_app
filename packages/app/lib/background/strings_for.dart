import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The strings for [locale], loaded rather than read off a context.
///
/// For the places that have no `Localizations` ancestor to ask. The evening
/// gate sits above `MaterialApp`, which is what gives it one timer for the
/// app's whole life; the widget refresh runs in an isolate with no widget tree
/// at all. Both still have to write words somebody reads.
///
/// Falls back to English rather than throwing, because a notification in the
/// wrong language beats no notification and beats a crash.
Future<AppLocalizations> stringsFor(Locale locale) async {
  if (!AppLocalizations.delegate.isSupported(locale)) {
    return await AppLocalizations.delegate.load(const Locale('en'));
  }
  return await AppLocalizations.delegate.load(locale);
}
