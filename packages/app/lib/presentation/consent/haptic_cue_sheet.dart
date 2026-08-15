import 'package:app/presentation/consent/consent_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Offers the haptic price cue, once, on the first run.
///
/// ## Why it is offered rather than just present
///
/// The cue was already built and nobody found it: it lives behind a long press
/// on the price, which is not a gesture anyone tries on a number. A feature
/// that has to be discovered by accident has not shipped.
///
/// It is offered rather than switched on because a phone that buzzes at a
/// touch nobody expected is worse than a feature nobody found — and because
/// the people this helps most are the ones least able to work out where an
/// unexpected vibration came from.
///
/// ## Why the wording leads with the gesture
///
/// The first line says how to use it, not what it is. Someone who taps
/// "Turn it on" and then cannot find it has gained nothing, and the gesture is
/// the part that is not guessable.
class HapticCueSheet extends StatelessWidget {
  const HapticCueSheet({
    required this.onEnable,
    required this.onSkip,
    super.key,
  });

  /// Turns the cue on.
  final VoidCallback onEnable;

  /// Leaves it off.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return ConsentSheet(
      title: context.l10n.hapticTitle,
      prose: [
        Text(context.l10n.hapticWhat, style: context.textTheme.bodyMedium),
        const SizedBox(height: PowerbillSpacing.space3),
        Text(
          context.l10n.hapticWhy,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
      decline: PlatformOutlinedButton(
        onPressed: onSkip,
        child: Text(context.l10n.hapticSkip),
      ),
      accept: PlatformFilledButton(
        onPressed: onEnable,
        child: Text(context.l10n.hapticEnable),
      ),
    );
  }
}
