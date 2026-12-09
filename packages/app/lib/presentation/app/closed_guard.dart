import 'package:bloc/bloc.dart';

/// Drops a state emitted after the cubit closed.
///
/// A screen's cubit closes when the user leaves the screen, which can happen
/// while a load it started is still waiting on the network or the database.
/// Emitting then throws a `StateError` that is reported as a crash.
mixin ClosedGuard<S> on Cubit<S> {
  @override
  void emit(S state) {
    if (isClosed) return;
    super.emit(state);
  }
}
