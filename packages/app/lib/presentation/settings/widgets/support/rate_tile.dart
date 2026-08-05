import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Asks the store for a review.
///
/// [InAppReview.requestReview] shows the system sheet without leaving the app,
/// which is the only form Apple permits and the only one anyone completes. It
/// is also rate-limited by the OS and silently does nothing once a user has
/// been asked recently — so this row can appear to do nothing at all, and that
/// is the platform working as designed rather than a bug to route around.
///
/// The store listing is the fallback for when the sheet is unavailable, which
/// covers sideloaded builds and any device without the store installed.
class RateTile extends StatelessWidget {
  const RateTile({super.key, InAppReview? review}) : _review = review;

  /// Injectable so a test does not reach for the platform channel.
  final InAppReview? _review;

  Future<void> _rate() async {
    final review = _review ?? InAppReview.instance;
    if (await review.isAvailable()) {
      await review.requestReview();
      return;
    }
    // On Android this resolves from the package name. On iOS it needs the
    // App Store id, which does not exist until the app has a listing — until
    // then this opens the store's own "not found" page rather than nothing,
    // and the sheet above is what actually runs on a shipped build.
    await review.openStoreListing();
  }

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: context.l10n.rateApp,
      value: const SizedBox.shrink(),
      onTap: _rate,
    );
  }
}
