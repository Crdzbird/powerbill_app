import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Which PVPC a household is actually on.
///
/// Two, not five. The publisher splits Spain two ways: peninsula, Canarias and
/// Baleares share one regulated series, and Ceuta y Melilla have their own.
/// REData accepts geographic parameters on the price endpoint and ignores
/// them, so offering Canarias as a separate choice would be offering a control
/// that changes nothing.
///
/// It is worth the choice it does offer. Four of the twenty-four hours of
/// 2026-08-17 differed between the two by up to 70 EUR/MWh, which is enough to
/// move which hour this app calls the cheapest.
enum PriceSeries {
  /// Peninsula, Canarias and Baleares.
  ///
  /// Named rather than left null. Null would mean "no filter", which was
  /// tempting because it is also what the server treats as its default, and it
  /// is wrong the moment both series are cached: an unfiltered read of a day
  /// with both in it returns two prices for every hour.
  mainland('ree_pvpc'),

  /// Ceuta y Melilla, published from ESIOS rather than REData.
  ceutaMelilla('ree_pvpc_cym');

  const PriceSeries(this.code);

  /// The source code to read and fetch. Never null: a read has to be filtered
  /// or it returns whichever series happens to be cached.
  final String code;

  /// The one stored, or [mainland] when nothing has been chosen.
  static PriceSeries of(PreferencesDataSource preferences) {
    final stored = preferences.read<String>(_key);
    for (final series in values) {
      if (series.name == stored) return series;
    }
    return mainland;
  }

  static String get _key => PreferencesEnum.priceSeries.cachedName;
}

/// Storing the choice, and answering the repository with it.
extension PriceSeriesStore on PreferencesDataSource {
  /// Which series this install reads.
  PriceSeries get priceSeries => PriceSeries.of(this);

  /// Records a choice.
  Future<void> setPriceSeries(PriceSeries series) =>
      write<String>(PriceSeries._key, value: series.name);
}

/// The repository's view of the choice.
///
/// Reads the preference on every call rather than holding it, because it can
/// change while the app is running and the next read has to be the new answer.
final class StoredSourceSelection implements SourceSelection {
  const StoredSourceSelection(this._preferences);

  final PreferencesDataSource _preferences;

  @override
  String? get code => _preferences.priceSeries.code;
}
