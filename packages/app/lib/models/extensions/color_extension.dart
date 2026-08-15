import 'package:daltonism/daltonism.dart';
import 'package:material_ui/material_ui.dart';

/// Adjusting a colour for the user's colour vision.
///
/// ## This used to be its own implementation, and it was broken
///
/// There was a hand-rolled LMS transform here — a third copy of maths the
/// daltonism package already had. It was written when `Color` exposed `red`,
/// `green` and `blue` as 0–255 integers, and it survived the move to `r`, `g`
/// and `b` as 0–1 doubles with the names updated but not the ranges.
///
/// So 0–1 values went into matrices expecting 0–255 and every result scaled
/// down by a factor of 255 and clamped to black; the severity branch divided
/// already-normalised values by 255 again; and `Color.fromARGB(a.toInt(), …)`
/// turned an alpha of 1.0 into 1, which is four tenths of one percent opaque.
/// Pure red came back `0x01010000` — very nearly transparent, very nearly
/// black — at every severity.
///
/// It only ran once a user turned a colour-vision setting on, which is to say
/// it only broke the app for the people the setting exists for.
extension ColorExtension on Color {
  /// This colour as someone with [type] would see it.
  Color colorBlindness(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => ColorTransform.simulate(this, type, severity: severity);

  /// This colour adjusted to stay distinguishable for someone with [type].
  Color colorBlindnessCorrected(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => ColorTransform.correct(this, type, severity: severity);
}
