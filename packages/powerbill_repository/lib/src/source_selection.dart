part of 'powerbill_repository.dart';

/// Which price series this install reads.
///
/// PVPC is not one price. The publisher splits Spain two ways, not five:
/// peninsula, Canarias and Baleares share one series, and Ceuta y Melilla have
/// their own. Four of the twenty-four hours of 2026-08-17 differed between
/// them by up to 70 EUR/MWh, which is enough to move which hour is cheapest.
///
/// An interface rather than a string, because the answer changes while the app
/// is running: somebody who moves, or who got it wrong the first time, must
/// see the next read come back with the other series rather than have to
/// relaunch.
abstract interface class SourceSelection {
  /// The source code to read, or null to let the server pick its default.
  String? get code;
}

/// Whatever the server calls default, which is the peninsular PVPC.
final class ServerDefaultSource implements SourceSelection {
  const ServerDefaultSource();

  @override
  String? get code => null;
}
