part of 'onesignal_cubit.dart';

sealed class OnesignalState extends Equatable {
  const OnesignalState();

  @override
  List<Object> get props => [];
}

final class OnesignalLoading extends OnesignalState {}

final class OnesignalGranted extends OnesignalState {
  const OnesignalGranted();

  @override
  List<Object> get props => [];
}

final class OnesignalDenied extends OnesignalState {
  const OnesignalDenied();

  @override
  List<Object> get props => [];
}

final class OnesignalError extends OnesignalState {
  const OnesignalError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
