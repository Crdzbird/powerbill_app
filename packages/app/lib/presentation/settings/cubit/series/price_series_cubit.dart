import 'package:app/models/price_series.dart';
import 'package:bloc/bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Which PVPC this household is on.
///
/// Above the router, because the answer changes what every priced screen
/// reads and one of them must not go on showing the other series.
final class PriceSeriesCubit extends Cubit<PriceSeries> {
  PriceSeriesCubit(this._preferences) : super(_preferences.priceSeries);

  final PreferencesDataSource _preferences;

  /// Records a choice.
  ///
  /// Nothing is cleared from the cache. Both series can sit in it at once and
  /// every read is filtered, so the rows for the one nobody is reading are
  /// simply not returned, and the screens refetch the moment they find the new
  /// series has no day cached yet.
  Future<void> change(PriceSeries series) async {
    if (state == series) return;
    await _preferences.setPriceSeries(series);
    emit(series);
  }
}
