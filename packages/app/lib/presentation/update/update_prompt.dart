import 'package:app/background/release_lookup.dart';
import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/update/update_sheet.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

/// Offers a newer release once per release, and never more than that.
///
/// Keyed on the release rather than on a flag, so "Later" means later for
/// this one and the next one still gets asked. The record is written whichever
/// way the sheet goes away, dismissal included: re-opening it every launch
/// until somebody taps a button is nagging, and nagging about an update people
/// have already decided against is how an app gets deleted rather than
/// updated.
///
/// The store is asked before anything is shown, so a launch with no update,
/// no network or no store costs one failed request and no sheet. [lookup]
/// answers null for all three.
Future<void> offerUpdateOnce(
  BuildContext context, {
  required PreferencesDataSource preferences,
  required ReleaseLookup lookup,
}) async {
  final release = await lookup.newerRelease();
  if (release == null || !context.mounted) return;

  final offered = preferences.read<String>(
    PreferencesEnum.updateOffered.cachedName,
  );
  if (offered == release.id) return;

  var accepted = false;
  await context.showSheet(
    KeyEnum.updateKey.key,
    glass: true,
    child: Builder(
      builder: (sheetContext) => UpdateSheet(
        release: release,
        onUpdate: () {
          accepted = true;
          Navigator.of(sheetContext).pop();
        },
        onLater: () => Navigator.of(sheetContext).pop(),
      ),
    ),
  );

  await preferences.write<String>(
    PreferencesEnum.updateOffered.cachedName,
    value: release.id,
  );
  if (accepted) await lookup.openUpdate();
}
