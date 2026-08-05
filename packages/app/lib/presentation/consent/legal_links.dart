import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Links to the two documents someone might want before answering.
///
/// In the sheet rather than behind it: a consent prompt that asks you to
/// decide while the terms are two screens away is asking you to guess.
class LegalLinks extends StatelessWidget {
  /// Creates the links.
  const LegalLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: PowerbillSpacing.space4,
      runSpacing: PowerbillSpacing.space2,
      children: [
        _Link(
          label: context.l10n.privacyPolicy,
          path: PowerbillRoutes.privacy.path,
        ),
        _Link(
          label: context.l10n.termsOfService,
          path: PowerbillRoutes.terms.path,
        ),
      ],
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({required this.label, required this.path});

  final String label;
  final String path;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // `push`, so reading a document returns to the sheet's decision rather
      // than dismissing the question unanswered.
      onTap: () => context.push(path),
      child: Text(
        label,
        style: context.textTheme.labelLarge?.copyWith(
          color: context.colorScheme.primary,
          decoration: TextDecoration.underline,
          decorationColor: context.colorScheme.primary,
        ),
      ),
    );
  }
}
