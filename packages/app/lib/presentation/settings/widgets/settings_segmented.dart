import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A labelled row of mutually exclusive choices.
///
/// A switch answers "on or off"; a segmented control answers "which one", and
/// names both answers. For a setting that picks between two materials the
/// second question is the one being asked, and the difference matters when
/// neither option is obviously the default.
class SettingsSegmented extends StatelessWidget {
  const SettingsSegmented({
    required this.label,
    required this.options,
    this.description,
    super.key,
  });

  /// What is being chosen.
  final String label;

  /// An optional line under the control explaining the consequence.
  final String? description;

  /// The choices, as (label, selected, onTap).
  final List<(String, bool, VoidCallback)> options;

  @override
  Widget build(BuildContext context) {
    final selected = options.indexWhere((option) => option.$2);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space4,
        vertical: PowerbillSpacing.space3,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: context.textTheme.bodyLarge),
          const SizedBox(height: PowerbillSpacing.space2),
          SegmentedButton<int>(
            segments: [
              for (final (index, option) in options.indexed)
                ButtonSegment(value: index, label: Text(option.$1)),
            ],
            // Never empty: an unrecognised state would otherwise leave the
            // control with nothing selected and no way back.
            selected: {if (selected < 0) 0 else selected},
            showSelectedIcon: false,
            onSelectionChanged: (choice) => options[choice.first].$3(),
          ),
          if (description case final text?) ...[
            const SizedBox(height: PowerbillSpacing.space2),
            Text(
              text,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
