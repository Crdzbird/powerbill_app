part of 'best_hours_cubit.dart';

sealed class BestHoursState extends Equatable {
  const BestHoursState();

  @override
  List<Object?> get props => [];
}

final class BestHoursLoading extends BestHoursState {
  const BestHoursLoading();
}

final class BestHoursLoaded extends BestHoursState {
  const BestHoursLoaded({
    required this.appliance,
    this.windows = const [],
    this.dearest,
    this.intervals = const [],
  });

  /// The load currently selected, whether one of the five or somebody's own.
  final Appliance appliance;

  /// The cheapest non-overlapping options, cheapest first. Empty when the
  /// cached data cannot contain a window that long.
  final List<PriceWindow> windows;

  /// The worst slot of the same length, for the "instead of" comparison.
  final PriceWindow? dearest;

  /// Every interval the search ran over — today, plus tomorrow when it has
  /// already been published.
  final List<PowerbillEntity> intervals;

  /// The recommended slot, or null when none is long enough.
  PriceWindow? get best => windows.isEmpty ? null : windows.first;

  /// The other viable slots.
  List<PriceWindow> get alternatives =>
      windows.length <= 1 ? const [] : windows.sublist(1);

  /// What the best slot costs for the selected load.
  Decimal? get bestCost => best?.costFor(appliance.watts);

  /// What the worst slot would have cost for the same load.
  Decimal? get dearestCost => dearest?.costFor(appliance.watts);

  /// How much running at [best] saves against the worst slot of the day.
  ///
  /// Null when there is nothing to compare against, and never negative — if
  /// the day is flat the saving is simply zero.
  Decimal? get saving {
    final cheap = bestCost;
    final expensive = dearestCost;
    if (cheap == null || expensive == null) return null;
    final delta = expensive - cheap;
    return delta < Decimal.zero ? Decimal.zero : delta;
  }

  /// The tariff day being shown, or empty when nothing was published.
  String get localDate => intervals.isEmpty ? '' : intervals.first.localDate;

  /// Whether the data covers more than the tariff day being shown.
  bool get spansTomorrow {
    final first = intervals.isEmpty ? null : intervals.first.localDate;
    return first != null && intervals.any((i) => i.localDate != first);
  }

  BestHoursLoaded copyWith({
    Appliance? appliance,
    List<PriceWindow>? windows,
    PriceWindow? dearest,
    List<PowerbillEntity>? intervals,
  }) => BestHoursLoaded(
    appliance: appliance ?? this.appliance,
    windows: windows ?? this.windows,
    dearest: dearest ?? this.dearest,
    intervals: intervals ?? this.intervals,
  );

  @override
  List<Object?> get props => [appliance, windows, dearest, intervals];
}

final class BestHoursError extends BestHoursState {
  const BestHoursError(this.error);

  /// The failure. Branch on `error.code`, never on `error.message`.
  final ApiError error;

  /// Whether this was a bad request rather than a transient failure.
  bool get isUserError => error.isUserError;

  @override
  List<Object?> get props => [error];
}
