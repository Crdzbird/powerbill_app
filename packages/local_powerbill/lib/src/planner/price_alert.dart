import 'package:local_powerbill/src/planner/price_window.dart';

/// The things worth interrupting someone about.
///
/// The first three are the topics the server advertises, worked out on the
/// device instead. Two of those never fired as pushes, and everything they
/// promise is already in the day this app downloads, so nothing here needs a
/// backend to be true.
///
/// [belowThreshold] is the one that is nobody else's business: it is a number
/// the person chose, so no server could send it and no web page could show
/// it.
enum PriceAlertKind {
  /// The single cheapest hour of the day is starting now.
  cheapestHour,

  /// The cheapest multi-hour block is starting now, for a longer load.
  cheapestWindow,

  /// The price is about to rise sharply.
  priceSpike,

  /// The price has come down to the figure this person asked to hear about.
  belowThreshold,
}

/// One notification to schedule: what it is about, and when to fire it.
final class PriceAlert {
  const PriceAlert({
    required this.kind,
    required this.at,
    required this.window,
  });

  /// Which alert this is.
  final PriceAlertKind kind;

  /// The instant to fire, in UTC.
  final DateTime at;

  /// The intervals the alert is about, for the text.
  final PriceWindow window;
}
