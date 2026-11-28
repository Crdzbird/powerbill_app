import 'package:app/crash/app_bloc_observer.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_crashlytics/local_crashlytics.dart';

final class _Locale extends Cubit<Locale> {
  _Locale() : super(const Locale('es'));

  void set(Locale locale) => emit(locale);
}

void main() {
  test('keeps the language key current, and nothing identifying', () async {
    final crash = MemoryCrashlytics();
    final previous = Bloc.observer;
    addTearDown(() => Bloc.observer = previous);
    Bloc.observer = AppBlocObserver(crash);

    final language = _Locale();
    await Future<void>.delayed(Duration.zero);
    expect(crash.keys, {'language': 'es'});

    language.set(const Locale('ca', 'ES'));
    await Future<void>.delayed(Duration.zero);
    expect(crash.keys, {'language': 'ca-ES'});
    await language.close();
  });
}
