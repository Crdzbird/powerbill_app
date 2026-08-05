import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/consent/legal_links.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Asks, once, whether analytics may be switched on.
///
/// Analytics is off before this is answered — the platform keys disable
/// collection at process start — so declining is not a change of state, it is
/// the state staying as it was. Asking after collection had already begun
/// would make the question decorative.
///
/// The wording is deliberately specific rather than reassuring. Firebase
/// attaches a pseudonymous app-instance identifier, which the App Store
/// privacy manifest declares as a device ID, so a blanket "we collect nothing"
/// here would contradict the label the store shows. Naming what is and is not
/// collected is both true and, on reading it, more reassuring than the vaguer
/// claim.
class AnalyticsConsentSheet extends StatelessWidget {
  /// Creates the sheet body.
  const AnalyticsConsentSheet({
    required this.onAllow,
    required this.onDecline,
    super.key,
  });

  /// Turns analytics on.
  final VoidCallback onAllow;

  /// Leaves it off.
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space6,
        PowerbillSpacing.space5,
        PowerbillSpacing.space6,
        PowerbillSpacing.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.analyticsTitle,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          Text(
            context.l10n.analyticsNoAccounts,
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: PowerbillSpacing.space3),
          Text(context.l10n.analyticsWhat, style: context.textTheme.bodyMedium),
          const SizedBox(height: PowerbillSpacing.space3),
          Text(
            context.l10n.analyticsWhy,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          const LegalLinks(),
          const SizedBox(height: PowerbillSpacing.space5),
          Row(
            children: [
              // Declining is as easy to reach as allowing, and neither is
              // styled to be the obvious answer. A consent prompt with a
              // hard-to-find "no" is not consent.
              Expanded(
                child: OutlinedButton(
                  onPressed: onDecline,
                  child: Text(context.l10n.analyticsDecline),
                ),
              ),
              const SizedBox(width: PowerbillSpacing.space3),
              Expanded(
                child: FilledButton(
                  onPressed: onAllow,
                  child: Text(context.l10n.analyticsAllow),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
