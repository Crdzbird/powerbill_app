/// The language the API should answer in.
///
/// ## Why this is a holder and not a constructor argument
///
/// The client is built in five places — three entrypoints, the legal screen,
/// and the background isolate that refreshes the home-screen widget — and only
/// two of them are anywhere near the widget tree that knows which language is
/// on screen. Threading a locale through all of them would mean the background
/// isolate either carried one it could not have or silently sent none.
///
/// So the app writes here once, when its locale resolves and again whenever
/// the user changes it, and every client built afterwards picks it up.
///
/// ## What to write
///
/// The locale the app is **actually rendering in**, not the device's. If
/// someone picks Catalan in-app on a German phone, the API has to be told
/// Catalan, or the push copy and the terms of service will disagree with the
/// screen around them.
///
/// The server takes underscores and quality values and falls back from a
/// regional tag to its base language, so `ca-ES-valencia`, `es_NI` and `en_GB`
/// all resolve. Nothing here needs normalising.
abstract final class ApiLanguage {
  static String? _tag;

  /// The tag to send, or null when the app has not resolved one yet.
  ///
  /// Null rather than a guess: the server already falls back to Spanish, and
  /// sending a language nobody chose is worse than sending none.
  static String? get tag => _tag;

  /// Records the language the app is rendering in.
  ///
  /// Blank is treated as "not set", so a caller need not special-case an empty
  /// locale on its way out of preferences.
  static set tag(String? value) =>
      _tag = (value == null || value.isEmpty) ? null : value;
}
