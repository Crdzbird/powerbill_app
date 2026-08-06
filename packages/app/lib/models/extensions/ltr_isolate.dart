/// Keeps a price from being taken apart by the Arabic around it.
///
/// ## What goes wrong without this
///
/// `0,23052 €/kWh` is a number and a unit — left-to-right regardless of the
/// language it sits in. Dropped into an Arabic sentence it is three runs with
/// a neutral `/` between two of them, and the bidi algorithm resolves that
/// neutral against the *paragraph* direction. So the segments reorder and the
/// unit renders `kWh/€`, which is not a unit anyone uses. Observed on device,
/// not theorised.
///
/// ## Why isolate rather than mark
///
/// U+2066 LEFT-TO-RIGHT ISOLATE and U+2069 POP DIRECTIONAL ISOLATE fence the
/// run off entirely: the text inside is laid out on its own, and — this is the
/// part a plain LRM does not give you — the text *outside* is laid out as if
/// the run were a single neutral object. So the Arabic parenthetical after it
/// keeps its own direction instead of being dragged around by the digits.
///
/// Invisible in every language. In a left-to-right one the isolate changes
/// nothing about the result, so this is applied unconditionally rather than
/// behind a check for which language is on screen.
extension LtrIsolate on String {
  /// This string, fenced off as a left-to-right run.
  String get ltrIsolated => isEmpty ? this : '\u2066$this\u2069';
}
