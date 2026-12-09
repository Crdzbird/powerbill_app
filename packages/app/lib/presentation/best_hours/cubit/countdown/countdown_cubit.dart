import 'package:app/background/live_activity.dart';
import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

/// Whether the lock-screen countdown can be offered, and whether it is on.
final class CountdownStatus extends Equatable {
  const CountdownStatus({this.supported = false, this.showing = false});

  /// Whether this device will show one at all. False on Android, on iOS
  /// before 16.2, and wherever somebody has turned Live Activities off.
  final bool supported;

  /// Whether one is on the lock screen now.
  final bool showing;

  CountdownStatus copyWith({bool? supported, bool? showing}) => CountdownStatus(
    supported: supported ?? this.supported,
    showing: showing ?? this.showing,
  );

  @override
  List<Object?> get props => [supported, showing];
}

/// Puts the cheapest window on the lock screen, and takes it off again.
///
/// Held here rather than in the button, because the button is inside a card
/// that is rebuilt every time the appliance changes, and a countdown already
/// running is not something a rebuild should forget about.
final class CountdownCubit extends Cubit<CountdownStatus>
    with ClosedGuard<CountdownStatus> {
  CountdownCubit(this._activity) : super(const CountdownStatus());

  final LiveActivity _activity;

  /// Asks the platform whether to offer this at all.
  ///
  /// Started, not awaited: the answer arrives in a frame or two and until it
  /// does the button is simply not there, which is the right thing to show
  /// while nobody knows yet.
  @awaitNotRequired
  Future<void> check() async =>
      emit(state.copyWith(supported: await _activity.isSupported));

  /// Shows the countdown, or takes it away if one is already showing.
  ///
  /// Every word is passed in resolved. The extension that draws it has no
  /// reach into the app's localisations, and neither has this.
  Future<void> toggle({
    required String title,
    required String appliance,
    required String unit,
    required String price,
    required String waiting,
    required String running,
    required DateTime startsAt,
    required DateTime endsAt,
  }) async {
    if (state.showing) {
      await _activity.hide();
      emit(state.copyWith(showing: false));
      return;
    }
    // What the platform says, not what was asked for. ActivityKit refuses when
    // too many activities are already on screen across every app, and a button
    // that reads "stop" over nothing is worse than one that did not move.
    final started = await _activity.show(
      title: title,
      appliance: appliance,
      unit: unit,
      price: price,
      waiting: waiting,
      running: running,
      startsAt: startsAt,
      endsAt: endsAt,
    );
    emit(state.copyWith(showing: started));
  }
}
