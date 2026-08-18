import 'package:local_powerbill/src/database/powerbill_database.dart';

/// The three bands a 2.0TD contract prices energy in.
///
/// Named as the tariff names them, untranslated, because they are the terms
/// printed on a Spanish bill and somebody comparing their contract is reading
/// those words off it.
enum TariffPeriod { punta, llano, valle }

/// Which band an interval falls in.
///
/// Worked out from the two fields the publisher already rendered in its own
/// zone, `localDate` and `localStartTime`, so no device timezone is consulted
/// and a phone in Berlin classifies a Spanish hour the same way a phone in
/// Seville does.
///
/// ## What this does not know
///
/// National holidays count as valle, and the fixed-date ones are listed below.
/// The moving ones are not: Good Friday is the only national holiday whose
/// date changes, and it is left out rather than guessed at. One misread day a
/// year shifts an average over a month by an amount too small to change any
/// answer this is used for, and inventing an Easter calculation to save it
/// would be more code than the error is worth.
///
/// Regional and local holidays are not here either, and cannot be: they depend
/// on where somebody lives, which this app deliberately does not know.
extension TariffPeriods on PowerbillEntity {
  /// The band, or null when the row has no wall clock to read.
  ///
  /// Null rather than a guess. Rows cached before the publisher sent those
  /// fields have an empty `localStartTime`, and putting them in valle would
  /// quietly weight a comparison towards the cheapest band.
  TariffPeriod? get tariffPeriod {
    final hour = _hour(localStartTime);
    if (hour == null) return null;
    if (_isRestDay(localDate)) return TariffPeriod.valle;
    if (hour < 8) return TariffPeriod.valle;
    if (hour < 10) return TariffPeriod.llano;
    if (hour < 14) return TariffPeriod.punta;
    if (hour < 18) return TariffPeriod.llano;
    if (hour < 22) return TariffPeriod.punta;
    return TariffPeriod.llano;
  }

  /// Weekends and the fixed-date national holidays, which are all valle.
  static bool _isRestDay(String localDate) {
    final day = DateTime.tryParse(localDate);
    if (day == null) return false;
    if (day.weekday == DateTime.saturday) return true;
    if (day.weekday == DateTime.sunday) return true;
    return _holidays.contains(localDate.substring(5));
  }

  /// `MM-dd` for every national holiday that falls on the same date each year.
  static const Set<String> _holidays = {
    '01-01', // Año Nuevo
    '01-06', // Epifanía
    '05-01', // Fiesta del Trabajo
    '08-15', // Asunción
    '10-12', // Fiesta Nacional
    '11-01', // Todos los Santos
    '12-06', // Constitución
    '12-08', // Inmaculada
    '12-25', // Navidad
  };

  /// The hour off a `HH:mm` the publisher rendered, or null.
  static int? _hour(String clock) {
    if (clock.length < 2) return null;
    final hour = int.tryParse(clock.substring(0, 2));
    return (hour == null || hour < 0 || hour > 23) ? null : hour;
  }
}
