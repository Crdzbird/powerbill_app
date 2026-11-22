import 'package:app/models/extensions/clock_label.dart';
import 'package:app/presentation/best_hours/widgets/window_span.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// When to start, set as the card's headline, and the span under it.
///
/// The start is the instruction and the rest qualifies it, so the start is
/// the largest type on the screen. The window's own wall-clock labels are
/// printed as they came, never reformatted.
final class WindowHeadline extends StatelessWidget {
  /// Creates the headline for [window].
  const WindowHeadline({
    required this.window,
    required this.tomorrow,
    this.trailing,
    super.key,
  });

  /// The recommended slot.
  final PriceWindow window;

  /// Whether the slot falls on the day after the one being shown.
  final bool tomorrow;

  /// An action on the whole plan, set level with the headline.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.recommendedSlot(
                  window.startLabel.clockIn(context),
                ),
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (tomorrow)
              Chip(
                label: Text(context.l10n.tomorrowBadge),
                visualDensity: VisualDensity.compact,
              ),
            ?trailing,
          ],
        ),
        Text(
          '${context.l10n.slotRange(
            window.startLabel.clockIn(context),
            window.endLabel.clockIn(context),
          )}'
          '  ·  ${formatSpan(context, window.span)}',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
