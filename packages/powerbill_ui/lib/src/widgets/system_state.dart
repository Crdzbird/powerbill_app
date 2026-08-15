import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';
import 'package:powerbill_ui/src/widgets/platform_filled_button.dart';

/// A screen with nothing to show: an error, an empty result, no connection.
///
/// The three screens that had this each carried their own copy, which is how
/// they drifted: same layout, same strings, slightly different padding. The
/// message and the retry callback are the only things that legitimately vary,
/// so they are the only parameters, and [message] arrives already localised
/// because this package holds no strings.
final class SystemState extends StatelessWidget {
  const SystemState({
    required this.message,
    super.key,
    this.icon = Icons.error_outline,
    this.onRetry,
    this.retryLabel,
    this.tone = SystemStateTone.error,
    this.padding = _defaultPadding,
  });

  /// An empty result rather than a failure: nothing is wrong, there is just
  /// nothing here. Rendered in the body colour, because a neutral outcome
  /// styled as an error reads as a bug.
  const SystemState.empty({
    required this.message,
    super.key,
    this.icon = Icons.inbox_outlined,
    this.onRetry,
    this.retryLabel,
    this.padding = _defaultPadding,
  }) : tone = SystemStateTone.neutral;

  /// Horizontal room to keep the message off the screen edges. Callers set the
  /// vertical part, because how much air an empty state needs depends on
  /// whether it sits alone or inside a scrolling list.
  static const _defaultPadding = EdgeInsets.symmetric(
    horizontal: PowerbillSpacing.space6,
  );

  /// The already-localised line shown to the user.
  final String message;

  /// The glyph above the message.
  final IconData icon;

  /// Called when the action is tapped. No callback, no button.
  final VoidCallback? onRetry;

  /// The already-localised action label. Required whenever [onRetry] is.
  final String? retryLabel;

  /// Whether this reads as a failure or as an ordinary empty state.
  final SystemStateTone tone;

  /// Room around the block.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (tone) {
      SystemStateTone.error => theme.colorScheme.error,
      SystemStateTone.neutral => theme.colorScheme.onSurfaceVariant,
    };

    return Center(
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: PowerbillSpacing.space3,
          children: [
            Icon(icon, size: PowerbillSpacing.space10, color: color),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            if (onRetry != null && retryLabel != null)
              PlatformFilledButton(
                onPressed: onRetry,
                child: Text(retryLabel!),
              ),
          ],
        ),
      ),
    );
  }
}

/// How a [SystemState] reads: a failure, or simply nothing to show.
enum SystemStateTone {
  /// Something went wrong.
  error,

  /// Nothing here, and nothing wrong.
  neutral,
}
