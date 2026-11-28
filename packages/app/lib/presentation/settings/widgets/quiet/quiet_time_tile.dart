import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One end of the quiet window: its label, its time, and a picker on tap.
class QuietTimeTile extends StatelessWidget {
  /// Shows [minutes] since midnight under [label].
  const QuietTimeTile({
    required this.label,
    required this.minutes,
    required this.onChanged,
    super.key,
  });

  /// What this end is.
  final String label;

  /// The time, in minutes since local midnight.
  final int minutes;

  /// Handed the new time, in minutes since local midnight.
  final Future<void> Function(int minutes) onChanged;

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
    return ListTile(
      title: Text(label, style: context.textTheme.bodyMedium),
      trailing: Text(
        MaterialLocalizations.of(context).formatTimeOfDay(
          time,
          alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
        ),
        style: context.textTheme.bodyMedium?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      onTap: () => unawaited(_pick(context, time)),
    );
  }

  Future<void> _pick(BuildContext context, TimeOfDay time) async {
    final picked = await showTimePicker(context: context, initialTime: time);
    if (picked == null) return;
    await onChanged(picked.hour * 60 + picked.minute);
  }
}
