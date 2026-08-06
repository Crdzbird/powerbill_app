import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Switches collection off, once, on installs that answered before the
/// decline actually did anything.
///
/// ## What went wrong
///
/// Firebase keeps two data-collection switches. The plist and the manifest set
/// Analytics' own; the app-wide one was never set, and Firebase defaults it on.
/// Declining then wrote nothing at all, on the reasoning that collection
/// starts off — so an install that said no carried on with the app-wide flag
/// enabled, which is also the flag the Settings toggle displays.
///
/// New installs are fine: both defaults are set now and the answer is applied
/// either way. Installs that answered before that are not, and they will never
/// be asked again, because being asked is what `analyticsAsked` records.
///
/// ## Why it switches everyone off rather than restoring what they chose
///
/// It cannot restore it. The old code stored only *that* the question was put,
/// never the answer, and both answers leave the same trace: allowing called
/// `setAutomaticDataCollectionEnabled(true)`, declining left the default —
/// which is also true. Nothing on the device distinguishes them.
///
/// So the choice is which way to be wrong. Leaving it on keeps collecting from
/// people who declined, which is the harm the consent sheet exists to prevent
/// and is not ours to accept on their behalf. Switching it off costs the
/// people who said yes a setting they can turn straight back on, in a screen
/// that now reports it truthfully. Off is the recoverable mistake.
///
/// Runs before the sheet, so an install that has never been asked is marked
/// as repaired without touching anything and never considers it again.
Future<void> repairAnalyticsConsentOnce(
  BuildContext context, {
  required PreferencesDataSource preferences,
}) async {
  final repaired =
      preferences.read<bool>(
        PreferencesEnum.analyticsConsentRepaired.cachedName,
      ) ??
      false;
  if (repaired) return;

  // Read before the awaits: this runs from a post-frame callback and the
  // element can be gone by the time the writes come back.
  final gdpr = context.read<GdprCubit>();
  final asked =
      preferences.read<bool>(PreferencesEnum.analyticsAsked.cachedName) ??
      false;

  // Only installs that already answered. A first run is about to be asked
  // properly, and turning collection off underneath that would be noise.
  if (asked) await gdpr.disableGdpr();

  await preferences.write<bool>(
    PreferencesEnum.analyticsConsentRepaired.cachedName,
    value: true,
  );
}
