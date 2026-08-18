import 'package:app/models/price_series.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Which PVPC this household is on, and which are on offer.
final class PriceSeriesState extends Equatable {
  const PriceSeriesState({required this.selected, this.offered});

  /// The one being read.
  final PriceSeries selected;

  /// The ones the server publishes, or null before the catalogue answers.
  ///
  /// Null means "not known yet" rather than "none": before the answer arrives
  /// every series is offered, because hiding the one somebody is already on
  /// would be worse than briefly offering one that turns out not to exist.
  final Set<PriceSeries>? offered;

  /// Whether [series] can be chosen.
  bool offers(PriceSeries series) => offered?.contains(series) ?? true;

  @override
  List<Object?> get props => [selected, offered];
}

/// Which PVPC this household is on.
///
/// Above the router, because the answer changes what every priced screen
/// reads and one of them must not go on showing the other series.
final class PriceSeriesCubit extends Cubit<PriceSeriesState> {
  PriceSeriesCubit(this._preferences, this._repository)
    : super(PriceSeriesState(selected: _preferences.priceSeries));

  final PreferencesDataSource _preferences;
  final PowerbillRepository _repository;

  /// Asks the server which series it actually publishes.
  ///
  /// A series this build knows about is not necessarily one the server serves:
  /// `ree_pvpc_cym` answers 500 until the backend that seeds it ships. Offering
  /// it anyway gives somebody in Ceuta a blank app and no way to tell why, so
  /// the catalogue decides what the picker shows.
  ///
  /// Anything stored that is no longer offered falls back, so an install left
  /// on a series that goes away heals itself rather than staying broken.
  @awaitNotRequired
  Future<void> load() async {
    final (error, sources) = await _repository.sources();
    if (error != null || sources == null) return;

    final codes = {for (final source in sources) source.code};
    final offered = {
      for (final series in PriceSeries.values)
        if (codes.contains(series.code)) series,
    };
    if (offered.isEmpty) return;

    final selected = offered.contains(state.selected)
        ? state.selected
        : PriceSeries.mainland;
    if (selected != state.selected) await _preferences.setPriceSeries(selected);
    emit(PriceSeriesState(selected: selected, offered: offered));
  }

  /// Records a choice.
  ///
  /// Nothing is cleared from the cache. Both series can sit in it at once and
  /// every read is filtered, so the rows for the one nobody is reading are
  /// simply not returned, and the screens refetch the moment they find the new
  /// series has no day cached yet.
  Future<void> change(PriceSeries series) async {
    if (state.selected == series) return;
    await _preferences.setPriceSeries(series);
    emit(PriceSeriesState(selected: series, offered: state.offered));
  }
}
