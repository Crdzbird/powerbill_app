import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Shown when the policy could not be fetched.
class PolicyUnavailable extends StatelessWidget {
  /// Creates the error state.
  const PolicyUnavailable({required this.onRetry, super.key});

  /// Fetches again.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PowerbillSpacing.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              color: context.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: PowerbillSpacing.space4),
            Text(
              context.l10n.privacyPolicyUnavailable,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
            const SizedBox(height: PowerbillSpacing.space4),
            TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
          ],
        ),
      ),
    );
  }
}
