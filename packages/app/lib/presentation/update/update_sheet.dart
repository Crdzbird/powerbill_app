import 'package:app/models/app_release.dart';
import 'package:app/presentation/consent/consent_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Says a newer release exists, and offers to go and get it.
///
/// Built on [ConsentSheet], which already solves the thing this needed: prose
/// that scrolls above two answers that do not, so the buttons stay reachable
/// on a short phone at a large text size. The naming is the only mismatch.
///
/// "Later" is styled no more quietly than "Update" for the same reason the
/// consent prompts give. This one is not a question of consent, but it is
/// still an interruption on a screen somebody opened to read a price, and a
/// dismissal that has to be hunted for is a dark pattern whatever it is for.
final class UpdateSheet extends StatelessWidget {
  /// Creates the sheet body.
  const UpdateSheet({
    required this.release,
    required this.onUpdate,
    required this.onLater,
    super.key,
  });

  /// What the store is offering.
  final AppRelease release;

  /// Starts the update, in place on Android and at the listing on iOS.
  final VoidCallback onUpdate;

  /// Dismisses the offer for this release, and only this one.
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    return ConsentSheet(
      title: context.l10n.updateTitle,
      prose: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: PowerbillSpacing.space3,
          children: [
            Text(context.l10n.updateBody, style: context.textTheme.bodyMedium),
            if (release.name.isNotEmpty)
              Text(
                context.l10n.updateVersion(release.name),
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ],
      decline: PlatformOutlinedButton(
        onPressed: onLater,
        child: Text(context.l10n.updateLater),
      ),
      accept: PlatformFilledButton(
        onPressed: onUpdate,
        child: Text(context.l10n.updateNow),
      ),
    );
  }
}
