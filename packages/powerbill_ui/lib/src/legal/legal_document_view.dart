import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/legal/legal_document.dart';
import 'package:powerbill_ui/src/legal/legal_section_view.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';

/// Renders a [LegalDocument] as slivers.
///
/// Slivers rather than a widget, so the host owns the app bar and the scroll
/// view. A privacy policy is long enough that it has to share a scrollable
/// with whatever chrome the screen already has.
///
/// No accept button and no scroll-to-the-end gate, unlike the component this
/// follows. Those exist for consent flows; this is a reference document a user
/// opens from Settings, and blocking a Back button until they have scrolled a
/// policy would be hostile.
class LegalDocumentSlivers extends StatelessWidget {
  /// Creates the slivers.
  const LegalDocumentSlivers({required this.document, super.key});

  /// The document to render.
  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space4,
        PowerbillSpacing.space2,
        PowerbillSpacing.space4,
        PowerbillSpacing.space8,
      ),
      sliver: SliverList.list(
        children: [
          if (document.intro case final intro?) ...[
            Text(intro, style: theme.textTheme.bodyLarge),
            const SizedBox(height: PowerbillSpacing.space5),
          ],
          for (final section in document.sections)
            LegalSectionView(section: section, muted: muted),
          if (document.footer case final footer?) ...[
            const SizedBox(height: PowerbillSpacing.space3),
            Text(footer, style: theme.textTheme.bodyMedium),
          ],
          if (document.lastUpdatedLabel case final updated?) ...[
            const SizedBox(height: PowerbillSpacing.space5),
            Text(
              updated,
              style: theme.textTheme.labelMedium?.copyWith(color: muted),
            ),
          ],
        ],
      ),
    );
  }
}
