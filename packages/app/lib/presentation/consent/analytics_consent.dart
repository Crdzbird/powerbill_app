import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/consent/analytics_consent_sheet.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Puts the analytics question once, on the first run that reaches the app.
///
/// Whether it has been asked is stored separately from the answer, because
/// "not asked yet" and "asked and declined" are different states and only the
/// first should reopen the sheet. Reading the analytics flag alone cannot tell
/// them apart — both are off.
///
/// Dismissing without choosing counts as declining, and as having been asked.
/// Analytics stays off either way, and re-opening the sheet on every launch
/// until someone picks a button is nagging, not consent.
Future<void> askAboutAnalyticsOnce(
  BuildContext context, {
  required PreferencesDataSource preferences,
}) async {
  if (preferences.read<bool>(PreferencesEnum.analyticsAsked.cachedName) ??
      false) {
    return;
  }

  final gdpr = context.read<GdprCubit>();
  var allowed = false;

  await context.showSheet(
    KeyEnum.analyticsConsentKey.key,
    isScrollControlled: false,
    // Short prose over the dashboard, with no list behind it to bleed
    // through — the case the sheet material is safe on.
    glass: true,
    child: Builder(
      builder: (sheetContext) => AnalyticsConsentSheet(
        onAllow: () {
          allowed = true;
          Navigator.of(sheetContext).pop();
        },
        onDecline: () => Navigator.of(sheetContext).pop(),
      ),
    ),
  );

  await preferences.write<bool>(
    PreferencesEnum.analyticsAsked.cachedName,
    value: true,
  );
  // Says so either way, rather than trusting the process default.
  //
  // This used to only ever turn collection *on*, on the reasoning that it
  // starts off and so declining needs no action. It did not start off: the
  // plist and the manifest set Analytics' own flag, while the app-wide flag
  // they never set defaults to enabled — and the app-wide one is what the
  // Settings toggle reads. A fresh install therefore showed the switch on
  // before the question had been answered, and declining left it on. Both
  // defaults are set now, but the answer is applied here regardless, so a
  // decline stays a decline without depending on two files on two platforms.
  if (allowed) {
    await gdpr.enableGdpr();
  } else {
    await gdpr.disableGdpr();
  }
}
