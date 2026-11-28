/// Every alert the app can show, by the name the backend and the native
/// code use for it.
///
/// Four are broadcast: the server works them out once for everyone and sends
/// them to a topic, so they arrive with the app closed. Two stay on the phone,
/// because one watches a price only this install knows and the other sums up
/// runs only this install recorded.
enum AlertKind {
  /// The cheapest hour of the day is starting.
  cheapestHour('cheapest_hour', isBroadcast: true),

  /// The cheapest block of hours is starting.
  cheapestWindow('cheapest_window', isBroadcast: true),

  /// The price is about to climb sharply.
  priceSpike('price_spike', isBroadcast: true),

  /// Tomorrow's prices are out, and this is their cheapest hour.
  tomorrowCheapest('tomorrow_cheapest', isBroadcast: true),

  /// The price has come down to the figure this person chose.
  belowPrice('below_price', isBroadcast: false),

  /// The Sunday summary of the week's runs.
  weekly('weekly', isBroadcast: false);

  const AlertKind(this.wire, {required this.isBroadcast});

  /// The name in topics, payloads, channel ids and iOS categories.
  final String wire;

  /// Whether the server sends this one, rather than the phone.
  final bool isBroadcast;

  /// The channel quiet hours move every alert to: low importance, no sound,
  /// no vibration.
  static const String quietChannelId = 'alerts_quiet';

  /// The Android channel and iOS category this alert is posted under.
  String get channelId => 'alerts_$wire';

  /// The broadcast kinds, in declaration order.
  static List<AlertKind> get broadcasts => [
    for (final kind in values)
      if (kind.isBroadcast) kind,
  ];

  /// The kind called [wire], or null when there is none.
  static AlertKind? fromWire(Object? wire) {
    for (final kind in values) {
      if (kind.wire == wire) return kind;
    }
    return null;
  }
}
