import 'package:powerbill_ui/powerbill_ui.dart';

/// One priced interval, in the form the home-screen widget renders.
///
/// ## Why instants and not a clock time
///
/// [startsAt] and [endsAt] are absolute, in milliseconds since epoch. The
/// widget picks the slot whose range contains "now" and is therefore right on
/// a phone set to any timezone, including one that disagrees with the tariff
/// zone. Nothing native has to know what Europe/Madrid is.
///
/// [label] is the publisher's own rendering — `12-13h` — shown verbatim,
/// exactly as the app does. A widget that reformatted it would be the one
/// surface displaying a different hour from the app it belongs to.
///
/// [amount] stays a string all the way to the widget. It arrives exact from
/// the API and there is no arithmetic to do on it here.
class WidgetSlot {
  /// Creates a slot.
  const WidgetSlot({
    required this.startsAt,
    required this.endsAt,
    required this.label,
    required this.amount,
    required this.band,
    required this.heightPercent,
  });

  /// Reads a slot back from stored JSON.
  factory WidgetSlot.fromJson(Map<String, dynamic> json) => WidgetSlot(
    startsAt: json['s'] as int,
    endsAt: json['e'] as int,
    label: json['l'] as String,
    amount: json['a'] as String,
    band: PriceBand.values.byName(json['b'] as String),
    heightPercent: json['h'] as int? ?? 50,
  );

  /// When this interval starts, in milliseconds since epoch, UTC.
  final int startsAt;

  /// When it ends, exclusive.
  final int endsAt;

  /// The publisher's label for the range.
  final String label;

  /// The price, formatted, exact, and never parsed.
  final String amount;

  /// How this price compares to the rest of its day.
  final PriceBand band;

  /// This price's height in the day's chart, 0 to 100.
  ///
  /// Computed here because the widget must not: the amounts are exact decimal
  /// strings, and asking a launcher or an extension to parse them into
  /// doubles to work out a bar height is how a rounding bug ends up on
  /// someone's home screen. Native code draws the number it is given.
  final int heightPercent;

  /// Whether [instant] falls in this interval. Half-open, so the boundary
  /// hour belongs to the slot starting at it and there is never a moment that
  /// matches two slots or none.
  bool covers(int instant) => instant >= startsAt && instant < endsAt;

  /// Keys are one character because this is serialised once per interval and
  /// stored in a shared preferences string that both platforms read on every
  /// widget redraw.
  Map<String, dynamic> toJson() => {
    's': startsAt,
    'e': endsAt,
    'l': label,
    'a': amount,
    'b': band.name,
    'h': heightPercent,
  };
}
