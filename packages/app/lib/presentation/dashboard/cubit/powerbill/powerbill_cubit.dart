import 'package:app/models/extensions/powerbill_cache_extension.dart';
import 'package:app/models/extensions/widget_interval_extension.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'powerbill_state.dart';

/// Owns the day's intervals and which one is current.
final class PowerbillCubit extends Cubit<PowerbillState> {
  PowerbillCubit(
    PowerbillRepository powerbillRepository, {
    this._widgetPublisher,
    this._localizations,
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now,
       _powerbillRepository = powerbillRepository,
       super(PowerbillLoading());

  final PowerbillRepository _powerbillRepository;

  /// Publishes to the home-screen widgets, or null where there are none: the
  /// tests, and any surface without a launcher.
  final WidgetPublisher? _widgetPublisher;

  /// The strings the widget shows, which it cannot look up for itself.
  /// Replaced by [relocalize] when the language on screen changes.
  AppLocalizations? _localizations;

  /// Reads the current instant. Injectable so a test can decide which hour it
  /// is rather than depend on when it runs.
  final DateTime Function() _now;

  List<PowerbillEntity> get _powerbills => switch (state) {
    final PowerbillLoaded loaded => loaded.powerbills,
    _ => const [],
  };

  /// Re-resolves which interval is playing at [current], on absolute instants
  /// so 15-minute rows and Spain's 23- and 25-hour days resolve correctly.
  /// Once the day on screen is over, loads the day that took its place.
  Future<void> checkCurrentTariff(DateTime current) async {
    final loaded = state;
    if (loaded is! PowerbillLoaded) return;
    if (_powerbills.endedBy(current)) return await fetchPowerbills();

    final match = _powerbills.currentAt(current);
    if (match == loaded.currentPowerbill) return;

    emit(
      PowerbillLoaded(
        powerbills: _powerbills,
        currentPowerbill: match,
        cheapestPowerbill: loaded.cheapestPowerbill,
      ),
    );
  }

  /// Every cached day, oldest first, as `yyyy-MM-dd` strings.
  Future<List<String>> availableDays() =>
      _powerbillRepository.getAvailableDays();

  /// Loads a day, going to the network only when the cache has nothing. A
  /// repeat call for the day on screen is a no-op and a cached new day is read
  /// from the database, so a day is fetched once. [refresh] always fetches.
  @awaitNotRequired
  Future<void> fetchPowerbills({
    String? localDate,
    bool refresh = false,
    String? source,
  }) async {
    final day = localDate ?? await _powerbillRepository.currentTariffDay();

    if (!refresh && _isAlreadyShowing(day)) return;

    emit(PowerbillLoading());

    if (!refresh) {
      final stored = await _powerbillRepository.getPowerbillByDate(day);
      if (stored.coversMoment(_now())) {
        await _emitLoaded(stored);
        return;
      }
    }

    final result = await _powerbillRepository.fetchByDate(
      day,
      source: source,
    );
    final error = result.$1;
    if (error != null) {
      emit(PowerbillError(error));
      return;
    }

    final powerbills = result.$2 ?? const <PowerbillEntity>[];
    emit(
      PowerbillLoaded(
        powerbills: powerbills,
        currentPowerbill: powerbills.currentAt(_now()),
        cheapestPowerbill: powerbills.cheapestBill,
      ),
    );
    await _publish(day, powerbills);
  }

  /// Switches to [l10n] and fetches the day again, tomorrow first when it is
  /// cached, so the labels the server writes follow the new language and the
  /// widget is republished in it. Offline, the cached day stays on screen.
  Future<void> relocalize(AppLocalizations l10n) async {
    _localizations = l10n;
    final day = await _powerbillRepository.currentTariffDay();
    final next = day.nextDay;
    if ((await _powerbillRepository.getPowerbillByDate(next)).isNotEmpty) {
      await _powerbillRepository.fetchByDate(next);
    }
    final (error, rows) = await _powerbillRepository.fetchByDate(day);
    if (error != null || rows == null) return await _emitCached(day);
    await _emitLoaded(rows);
  }

  /// Hands the day to the home-screen widgets, and tomorrow with it.
  Future<void> _publish(String day, List<PowerbillEntity> rows) =>
      publishDayWithTomorrow(
        _widgetPublisher,
        day,
        rows,
        l10n: _localizations,
        repository: _powerbillRepository,
      );

  /// Whether [day] is already on screen with data.
  ///
  /// Guards against redundant work, not against staleness — a day's prices do
  /// not change once published, so there is nothing to miss by not re-reading.
  bool _isAlreadyShowing(String day) {
    final current = state;
    return current is PowerbillLoaded &&
        current.powerbills.isNotEmpty &&
        current.localDate == day;
  }

  /// Loads one day from the cache only, never the network. Without
  /// [localDate] it uses the current tariff day.
  @awaitNotRequired
  Future<void> localPowerbills([String? localDate]) async {
    emit(PowerbillLoading());
    final day = localDate ?? await _powerbillRepository.currentTariffDay();
    await _emitCached(day);
  }

  /// Emits [day] from the database. Assumes a loading state is already shown.
  Future<void> _emitCached(String day) async =>
      await _emitLoaded(await _powerbillRepository.getPowerbillByDate(day));

  /// Emits [powerbills] and hands them to the home-screen widgets.
  ///
  /// The cheapest interval comes from the rows being emitted, not from the
  /// database's "cheapest of the most recent cached day": once tomorrow is
  /// cached that day is tomorrow, so from the evening on the dashboard put
  /// tomorrow's cheapest hour under today's curve, outside its own scale.
  Future<void> _emitLoaded(List<PowerbillEntity> powerbills) async {
    emit(
      PowerbillLoaded(
        powerbills: powerbills,
        currentPowerbill: powerbills.currentAt(_now()),
        cheapestPowerbill: powerbills.cheapestBill,
      ),
    );
    await _publish(powerbills.firstOrNull?.localDate ?? '', powerbills);
  }
}
