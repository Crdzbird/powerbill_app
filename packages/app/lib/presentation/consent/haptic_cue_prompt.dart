import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/consent/haptic_cue_sheet.dart';
import 'package:app/presentation/settings/cubit/haptic/haptic_cues_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

/// Offers the haptic cue once, on the first run that reaches the app.
///
/// Whether it has been offered is stored apart from the answer, because "not
/// asked" and "asked and declined" are different states and only the first
/// should reopen the sheet — the cue flag alone cannot tell them apart, since
/// both are off.
///
/// Dismissing without choosing counts as declining, and as having been asked.
/// Re-opening on every launch until someone picks a button is nagging, and
/// nagging about an accessibility feature is its own kind of rude.
///
/// It can still be turned on later from Settings. A first-run prompt that is
/// the *only* way to reach a feature is a worse trap than no prompt: someone
/// who dismisses it while finding their feet has locked themselves out.
Future<void> offerHapticCueOnce(
  BuildContext context, {
  required PreferencesDataSource preferences,
}) async {
  if (preferences.read<bool>(PreferencesEnum.hapticCuesAsked.cachedName) ??
      false) {
    return;
  }

  final cues = context.read<HapticCuesCubit>();
  var enabled = false;

  await context.showSheet(
    KeyEnum.hapticCueKey.key,
    // Scroll-controlled, so the sheet may pass the 9/16 of the screen a
    // plain one is capped at. Below that cap it overflowed on a short phone
    // and the buttons went under the gesture bar; ConsentSheet keeps it only
    // as tall as it needs either way.
    // Short prose over the dashboard, with no list behind it to bleed
    // through — the case the sheet material is safe on.
    glass: true,
    child: Builder(
      builder: (sheetContext) => HapticCueSheet(
        onEnable: () {
          enabled = true;
          Navigator.of(sheetContext).pop();
        },
        onSkip: () => Navigator.of(sheetContext).pop(),
      ),
    ),
  );

  await preferences.write<bool>(
    PreferencesEnum.hapticCuesAsked.cachedName,
    value: true,
  );
  if (enabled) await cues.change(enabled: true);
}
