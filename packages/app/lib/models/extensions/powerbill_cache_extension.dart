import 'package:powerbill_repository/powerbill_repository.dart';

/// Whether a stored day is good enough to render without asking the network.
extension PowerbillCacheExtension on List<PowerbillEntity> {
  /// True when these rows can answer what power costs at [instant].
  ///
  /// Row count is not coverage, and this is the check that gets it wrong.
  /// A day can be stored and still be useless: `currentTariffDay` keeps a
  /// single interval so it can resolve the date offline, and a fetch that
  /// failed part-way leaves a handful of hours with gaps between them. Both
  /// pass a "some rows exist" test and leave the screen with no price for the
  /// hour the user is actually in — which is what shipped, and what a device
  /// showed within a minute of being handed the app.
  bool coversMoment(DateTime instant) =>
      length > 1 && currentAt(instant) != null;

  /// True when every row has ended by [instant], so the day on screen is over
  /// and the next one has to be loaded.
  bool endedBy(DateTime instant) =>
      isNotEmpty && every((bill) => !bill.endsAt.isAfter(instant));
}
