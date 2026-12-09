import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Probe extends Cubit<int> with ClosedGuard<int> {
  _Probe() : super(0);

  Future<void> loadAfter(Future<void> work) async {
    await work;
    emit(1);
  }
}

void main() {
  test('a load that finishes after the screen closed is dropped', () async {
    final cubit = _Probe();
    final pending = cubit.loadAfter(Future<void>.delayed(Duration.zero));

    await cubit.close();

    await expectLater(pending, completes);
    expect(cubit.state, 0);
  });

  test('an open cubit still emits', () async {
    final cubit = _Probe();

    await cubit.loadAfter(Future<void>.value());

    expect(cubit.state, 1);
    await cubit.close();
  });
}
