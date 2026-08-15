import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A titled group of settings rows.
///
/// The screen used to be one flat list of four different row treatments —
/// labelled chips, switches with paragraphs under them, bare text — with
/// nothing saying where one concern ended and the next began. Grouping is what
/// makes a settings screen scannable: you look for the heading, not the row.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.children,
    super.key,
  });

  /// The section heading, already localised.
  final String title;

  /// The rows inside it.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PowerbillSpacing.space4,
        PowerbillSpacing.space5,
        PowerbillSpacing.space4,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: PowerbillSpacing.space3,
              bottom: PowerbillSpacing.space2,
            ),
            child: Text(
              title.toUpperCase(),
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          // A Material, not a DecoratedBox. Every row in here is a ListTile or
          // an InkWell, and both paint their ripple onto the nearest Material
          // ancestor, which was the page behind this box: Flutter asserted on
          // it six times a visit and the taps landed with no feedback at all.
          // Clipped, so the ripple stops at the rounded corner it starts in.
          Material(
            color: context.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(PowerbillRadius.lg),
            clipBehavior: Clip.antiAlias,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
