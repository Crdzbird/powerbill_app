import 'package:app/presentation/settings/cubit/haptic/haptic_cues_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haptic_morse/haptic_morse.dart';
import 'package:haptic_morse/haptic_morse_vibration.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Taps out today's price band on the motor, in Morse.
///
/// ## Why this exists
///
/// The band is currently carried by a colour, a word and a bar. All three want
/// eyes. This is the same fact through a sense that does not — you can hold
/// the price on the way out of the door and know whether to put the washing on
/// without looking at anything.
///
/// One letter, not the price: C, A, H or T. A five-digit number in Morse is
/// eleven seconds of buzzing and nobody decodes it. One letter is under a
/// second, and the four are deliberately unlike each other as shapes —
/// `-·-·`, `·-`, `····`, `-` — so they stay apart through a motor rather than
/// only on paper.
///
/// ## When the motor cannot do it
///
/// Morse is carried entirely by the *ratio* of long to short. A device that
/// can only switch its motor on for a fixed time cannot express that, so
/// playing it anyway would produce a uniform buzz that says nothing. In that
/// case the letter and its Morse are shown instead, which is what the package
/// itself recommends and is still useful — it is a legible fallback rather
/// than a silent failure.
abstract final class BandHaptics {
  static const _haptics = HapticVibration();

  /// Plays [band] only if the user asked for the cue.
  ///
  /// Silent otherwise: a phone that buzzes at a touch nobody expected is worse
  /// than a feature nobody found, and hardest on the people this is for.
  static Future<void> playIfEnabled(BuildContext context, PriceBand band) {
    if (!context.read<HapticCuesCubit>().state) return Future<void>.value();
    return play(
      band: band,
      l10n: AppLocalizations.of(context),
      messenger: ScaffoldMessenger.maybeOf(context),
      // Resolved here rather than where the bar is built: the scope is an
      // inherited widget and the bar is built in the overlay above it.
      glass: GlassScope.resolve(context),
    );
  }

  /// Plays [band] as Morse, or shows it when the motor cannot keep time.
  ///
  /// Takes the messenger and strings up front rather than the context: the
  /// await means the element may be gone by the time this needs them.
  static Future<void> play({
    required PriceBand band,
    required AppLocalizations l10n,
    required ScaffoldMessengerState? messenger,
    bool glass = false,
  }) async {
    final letter = _letterFor(band, l10n);
    // Falls back on the letter itself if a translation ever supplies something
    // with no Morse representation — an empty pattern would be a dead press.
    final morse = letter.toMorseString() ?? '';

    if (await _haptics.hasCustomVibrationsSupport()) {
      await _haptics.vibrateText(letter);
      return;
    }

    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        GlassSnackBar.resolved(
          glass: glass,
          content: Text(l10n.bandHapticMorse(letter, morse)),
        ),
      );
  }

  /// The letter each band is tapped out as.
  ///
  /// Localised, because the mnemonic only works if the letter starts the word
  /// the user's language uses — and translations must pick letters that exist
  /// in Morse, which the string's description says.
  static String _letterFor(PriceBand band, AppLocalizations l10n) =>
      switch (band) {
        PriceBand.cheap => l10n.bandCheapLetter,
        PriceBand.average => l10n.bandAverageLetter,
        PriceBand.above => l10n.bandAboveLetter,
        PriceBand.top => l10n.bandTopLetter,
      };
}
