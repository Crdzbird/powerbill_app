part of 'powerbill_cubit.dart';

sealed class PowerbillState extends Equatable {
  const PowerbillState();

  @override
  List<Object?> get props => [];
}

final class PowerbillLoading extends PowerbillState {}

final class PowerbillLoaded extends PowerbillState {
  const PowerbillLoaded({
    this.powerbills = const [],
    this.currentPowerbill,
    this.cheapestPowerbill,
  });

  /// Every interval of the day, in chronological order.
  ///
  /// Drive the UI from `powerbills.length` — never from a hard-coded 24. The
  /// wholesale series publishes 96 rows, and Spain has a 23-hour day in March
  /// and a 25-hour day in October.
  final List<PowerbillEntity> powerbills;

  /// The interval covering right now, or null when none does.
  ///
  /// Nullable on purpose: an empty sentinel dated "now" would render as though
  /// it were a real, free tariff.
  final PowerbillEntity? currentPowerbill;

  /// The cheapest interval of the day, or null when there is no data.
  final PowerbillEntity? cheapestPowerbill;

  /// Which series these rows came from, e.g. `ree_pvpc`.
  String? get source => powerbills.seriesSource;

  /// The day these rows belong to, as `yyyy-MM-dd`.
  String? get localDate => powerbills.seriesLocalDate;

  @override
  List<Object?> get props => [powerbills, currentPowerbill, cheapestPowerbill];
}

final class PowerbillError extends PowerbillState {
  const PowerbillError(this.error);

  /// The failure, carrying a machine-readable [ApiError.code].
  ///
  /// Branch on `error.code`, never on `error.message` — the message is written
  /// for humans and the backend may reword it.
  final ApiError error;

  /// Whether this was a bad request rather than a transient failure.
  ///
  /// A `400` is the caller's fault and must be shown as a user error, not as a
  /// crash and not as "try again".
  bool get isUserError => error.isUserError;

  @override
  List<Object?> get props => [error];
}
