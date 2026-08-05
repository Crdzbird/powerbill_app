import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/discover/model/discover_entry.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One feature in the tour: glyph, name, and what it is for.
class DiscoverRow extends StatelessWidget {
  const DiscoverRow({required this.entry, super.key});

  final DiscoverEntry entry;

  @override
  Widget build(BuildContext context) {
    final title = entry.title(context);
    final detail = entry.detail(context);

    // One node for the row rather than three. A screen reader announcing
    // "icon, Best hours, The cheapest window to run a washing machine" as
    // three separate stops turns a ten-item list into thirty swipes.
    return Semantics(
      label: '$title. $detail',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PowerbillSpacing.space6,
          vertical: PowerbillSpacing.space3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: PowerbillSpacing.space4,
          children: [
            // Nudged down to sit on the title's optical centre rather than its
            // ascender line, which is where a top-aligned icon lands next to
            // two lines of text.
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                entry.icon,
                size: 22,
                color: context.colorScheme.primary,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: PowerbillSpacing.space1,
                children: [
                  Text(
                    title,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    detail,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
