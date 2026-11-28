import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:app/presentation/router/powerbill_routes.dart';

/// Where tapping an alert takes somebody.
final class AlertDestination {
  /// The screen at [location], showing [day] when it is the day trend.
  const factory AlertDestination({required String location, String? day}) =
      AlertDestination._;

  const AlertDestination._({required this.location, this.day});

  /// The screen [tap] belongs on.
  ///
  /// Today's moments open the dashboard, blocks of hours open Best hours, and
  /// anything about a particular day opens that day's trend.
  factory AlertDestination.of(AlertTap tap) => switch (tap.kind) {
    AlertKind.cheapestHour || AlertKind.belowPrice => AlertDestination(
      location: PowerbillRoutes.dashboard.path,
    ),
    AlertKind.cheapestWindow || AlertKind.weekly => AlertDestination(
      location: PowerbillRoutes.bestHours.path,
    ),
    AlertKind.priceSpike || AlertKind.tomorrowCheapest => AlertDestination(
      location: PowerbillRoutes.dayTrend.path,
      day: tap.day,
    ),
  };

  /// The location to go to.
  final String location;

  /// The day shown, for the day trend.
  final String? day;

  /// What the day trend route reads its day from.
  Object? get extra => day == null ? null : {'localDate': day};
}
