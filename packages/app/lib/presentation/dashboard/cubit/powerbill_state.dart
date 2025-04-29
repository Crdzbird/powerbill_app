part of 'powerbill_cubit.dart';

sealed class PowerbillState extends Equatable {
  const PowerbillState();

  @override
  List<Object> get props => [];
}

final class PowerbillLoading extends PowerbillState {}

final class PowerbillLoaded extends PowerbillState {
  PowerbillLoaded({
    this.powerbills = const [],
    PowerbillEntity? cheapestPowerbill,
  }) : cheapestPowerbill = cheapestPowerbill ?? PowerbillEntity();

  final List<PowerbillEntity> powerbills;
  final PowerbillEntity cheapestPowerbill;

  @override
  List<Object> get props => [powerbills, cheapestPowerbill];
}

final class PowerbillError extends PowerbillState {
  const PowerbillError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
