import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A setting whose value opens a picker: label on the left, current value and
/// a chevron on the right.
///
/// The value used to be a `Chip` — an outlined pill that reads as a button you
/// press rather than as the current state, and whose width changed with the
/// text so no two rows lined up. Plain text against a chevron is the platform
/// idiom on both, and it lets the values sit on one right edge.
class SettingsValueRow extends StatelessWidget {
  const SettingsValueRow({
    required this.label,
    required this.value,
    this.onTap,
    super.key,
  });

  /// What the setting is called.
  final String label;

  /// What it is currently set to. A widget rather than a string because some
  /// values carry a flag or a swatch alongside the text.
  final Widget value;

  /// Opens the picker.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PowerbillRadius.lg),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PowerbillSpacing.space4,
          vertical: PowerbillSpacing.space3,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: context.textTheme.bodyLarge),
            ),
            // Flexible so a long value in a wordier locale shortens rather
            // than pushing the chevron off the row.
            Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: DefaultTextStyle.merge(
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  child: value,
                ),
              ),
            ),
            if (onTap != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: PowerbillSpacing.space1,
                ),
                // Directional, and the glyph too: in Arabic the row reads
                // right to left, so a chevron pointing right points back the
                // way the user came.
                child: Icon(
                  Icons.chevron_right,
                  textDirection: Directionality.of(context),
                  size: 20,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
