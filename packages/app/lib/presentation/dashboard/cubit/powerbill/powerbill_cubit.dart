import 'package:app/models/extensions/powerbill_cache_extension.dart';
import 'package:app/models/extensions/widget_interval_extension.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'powerbill_state.dart';

/// Owns the day's intervals and which one is current.
final class PowerbillCubit extends Cubit<PowerbillState> {
  PowerbillCubit(
    PowerbillRepository powerbillRepository, {
    WidgetPublisher? widgetPublisher,
    AppLocalizations? localizations,
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now,
       _powerbillRepository = powerbillRepository,
       _widgetPublisher = widgetPublisher,
       _localizations = localizations,
       super(PowerbillLoading());

  final PowerbillRepository _powerbillRepository;

  /// Publishes the day to the home-screen widgets, or null where there are
  /// none to publish to — the tests, and any surface without a launcher.
  final WidgetPublisher? _widgetPublisher;

  /// The strings the widget shows, which it cannot look up for itself.
  /// Captured when the dashboard is created, so a language change reaches the
  /// widget the next time the dashboard opens. Only the band words lag; the
  /// prices are right either way.
  final AppLocalizations? _localizations;

  /// Reads the current instant. Injectable so a test can decide which hour it
  /// is instead of depending on when it happens to run.
  final DateTime Function() _now;

  List<PowerbillEntity> get _powerbills => switch (state) {
    final PowerbillLoaded loaded => loaded.powerbills,
    _ => const [],
  };

  /// Re-resolves which interval is playing at [current].
  ///
  /// Matches on absolute instants (`startsAt <= now < endsAt`) rather than by
  /// comparing `.hour`. The old hour-index match broke three ways: it could
  /// not represent the 15-minute wholesale series, it misfired on Spain's
  /// 23- and 25-hour DST days, and it compared device-local hours against
  /// timestamps that were not in the device's zone.
  Future<void> checkCurrentTariff(DateTime current) async {
    final loaded = state;
    if (loaded is! PowerbillLoaded) return;

    final match = _powerbills.currentAt(current);
    // Nothing to do if the same interval is still current — emitting here
    // would rebuild the dashboard on every timer tick.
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

  /// Loads a day, going to the network only when the cache has nothing for
  /// it.
  ///
  /// The dashboard calls this once, when it is first built. After that:
  ///
  /// - Re-entering the screen is a **no-op** while the same day is already
  ///   loaded. Previously every rebuild re-queried the database and flashed
  ///   the loading state.
  /// - A **new day whose prices are already cached** is read straight from the
  ///   database. The date rolling over is not by itself a reason to fetch;
  ///   only the absence of data for that day is.
  ///
  /// So the app issues at most one request per day it has never seen, and
  /// none at all once that day is stored. [refresh] is the deliberate
  /// exception, for the pull-to-refresh and the toolbar button.
  Future<void> fetchPowerbills({
    String? localDate,
    bool refresh = false,
    String? source,
  }) async {
    // Cache-first, so this is a local read once anything is stored.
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
        cheapestPowerbill: await localCheapestPowerbillToday(),
      ),
    );
    await _publish(day, powerbills);
  }

  /// Hands the day to the home-screen widgets.
  Future<void> _publish(String day, List<PowerbillEntity> powerbills) async {
    final l10n = _localizations;
    if (l10n == null) return;
    await _widgetPublisher?.publishDay(day, powerbills, l10n: l10n);
  }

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

  /// The cheapest cached interval of the most recent cached day.
  Future<PowerbillEntity?> localCheapestPowerbillToday() =>
      _powerbillRepository.getCheapestPowerbillToday();

  /// Loads one day from the cache only, never the network.
  ///
  /// Omitting [localDate] uses the current tariff day.
  Future<void> localPowerbills([String? localDate]) async {
    emit(PowerbillLoading());
    final day = localDate ?? await _powerbillRepository.currentTariffDay();
    await _emitCached(day);
  }

  /// Emits [day] from the database. Assumes a loading state is already shown.
  Future<void> _emitCached(String day) async =>
      _emitLoaded(await _powerbillRepository.getPowerbillByDate(day));

  /// Emits [powerbills] and hands them to the home-screen widgets.
  Future<void> _emitLoaded(List<PowerbillEntity> powerbills) async {
    emit(
      PowerbillLoaded(
        powerbills: powerbills,
        currentPowerbill: powerbills.currentAt(_now()),
        cheapestPowerbill: await localCheapestPowerbillToday(),
      ),
    );
    await _publish(powerbills.firstOrNull?.localDate ?? '', powerbills);
  }
}
