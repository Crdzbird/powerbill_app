import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/consent/analytics_consent_sheet.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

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
    // Scroll-controlled, so the sheet may pass the 9/16 of the screen a
    // plain one is capped at. Below that cap it overflowed on a short phone
    // and the buttons went under the gesture bar; ConsentSheet keeps it only
    // as tall as it needs either way.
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
  // Recorded either way. GdprCubit stores the answer and applies it, so this
  // is the only place the question's outcome is turned into a decision — and
  // every later launch reads the record rather than asking Firebase what it
  // thinks the user wanted.
  await (allowed ? gdpr.enableGdpr() : gdpr.disableGdpr());
}
