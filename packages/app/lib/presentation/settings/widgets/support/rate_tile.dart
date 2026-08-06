import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:dart_envs/dart_envs.dart';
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
/// covers sideloaded builds and any device without the store installed. It
/// needs the App Store id on iOS and takes it from the build; Android resolves
/// the listing from the package name and needs nothing.
class RateTile extends StatelessWidget {
  const RateTile({super.key, InAppReview? review}) : _review = review;

  /// Injectable so a test does not reach for the platform channel.
  final InAppReview? _review;

  Future<void> _rate(BuildContext context) async {
    // Read before the await, not after: the element can be gone by the time
    // the sheet's availability check comes back.
    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
    final review = _review ?? InAppReview.instance;
    if (await review.isAvailable()) {
      await review.requestReview();
      return;
    }
    final storeId = DartEnvs().appStoreId;
    // No id and no Android package to fall back on means nowhere to send
    // anyone, so this does nothing rather than opening the store's "not found"
    // page. The sheet above is what runs on a shipped build in any case.
    if (storeId.isEmpty && isIOS) return;
    await review.openStoreListing(appStoreId: storeId);
  }

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: context.l10n.rateApp,
      value: const SizedBox.shrink(),
      onTap: () => _rate(context),
    );
  }
}
