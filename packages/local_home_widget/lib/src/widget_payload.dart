import 'package:local_home_widget/src/widget_slot.dart';

/// A whole tariff day, published for the home-screen widgets to read.
///
/// Published in one write rather than the current hour pushed twenty-four
/// times: a widget must stay right long after the app is killed, and both
/// platforms can re-render from stored data without waking Dart — iOS builds
/// a timeline from it, Android reads it on each update.
class WidgetPayload {
  /// Creates a payload.
  const WidgetPayload({
    required this.tariffDay,
    required this.unit,
    required this.slots,
    required this.updatedAt,
    required this.bandLabels,
    required this.emptyLabel,
    this.cheapestLabel = '',
    this.tomorrow = const [],
    this.tomorrowDay = '',
    this.baseUrl = '',
    this.decimalSeparator = '.',
  });

  /// The publisher's calendar day.
  final String tariffDay;

  /// The unit shown next to the price.
  final String unit;

  /// Every interval of the day, in order.
  final List<WidgetSlot> slots;

  /// When this was published, in milliseconds since epoch.
  final int updatedAt;

  /// The band names, already translated. Carried here because neither widget
  /// can translate: a launcher and an extension each render in their own
  /// process, with no reach into the app's localisations.
  final Map<String, String> bandLabels;

  /// What to say when there is no price to show, already translated.
  final String emptyLabel;

  /// What to call the cheapest stretch of the day, already translated.
  ///
  /// Read by the Siri and Shortcuts answer rather than by the widget. The
  /// answer is assembled natively from the day already stored here, so asking
  /// costs one read and no launch, and an extension has no way of its own to
  /// say "cheapest today" in any of the seventeen languages this app is read
  /// in.
  final String cheapestLabel;

  /// Where the iOS widget should fetch a new day from once this one ends.
  ///
  /// Carried in the payload because an app extension has no dart-defines and
  /// therefore no idea which flavour built it. Publishing it means the widget
  /// always talks to the same backend the app does, including a LAN address
  /// during development, without the URL being written down twice.
  final String baseUrl;

  /// The decimal separator of the reader's language, for showing amounts.
  ///
  /// Amounts stay in the slots with a point, because the native readers parse
  /// them to find the cheapest slot. This is only for drawing them.
  final String decimalSeparator;

  /// Tomorrow's intervals, empty until the day-ahead prices are published.
  ///
  /// Carried so the widget can be flipped to tomorrow without waking the app.
  /// Spanish prices arrive around 20:15, and the evening is exactly when the
  /// useful answer is "03:00 tonight" rather than anything left of today.
  final List<WidgetSlot> tomorrow;

  /// The day [tomorrow] belongs to, empty when there is none.
  final String tomorrowDay;

  /// Whether there is a second day to offer.
  bool get hasTomorrow => tomorrow.isNotEmpty;

  /// The slot covering [instant], or null when the day does not reach it.
  WidgetSlot? slotAt(int instant) {
    for (final slot in slots) {
      if (slot.covers(instant)) return slot;
    }
    return null;
  }

  /// Whether the published day no longer covers [instant].
  ///
  /// What "refresh at midnight" means here. Read from the data — the last
  /// slot's end — not the device clock, because the tariff day belongs to the
  /// publisher's zone. An empty day is always stale.
  bool isStaleAt(int instant) => slots.isEmpty || instant >= slots.last.endsAt;
}
