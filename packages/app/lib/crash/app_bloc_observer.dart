import 'dart:async';

import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:birdy_logger/birdy_logger.dart';
import 'package:bloc/bloc.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:local_crashlytics/local_crashlytics.dart';

/// Watches every cubit: logs its changes while developing, reports its
/// errors, and keeps the crash reporter's language and series keys current.
final class AppBlocObserver extends BlocObserver {
  /// Reports through [crash].
  const AppBlocObserver(this.crash);

  /// Where the custom keys go.
  final CrashlyticsDatasource crash;

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _key(bloc.state);
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (DartEnvs().debug) 'onChange($change)'.blog(tag: '${bloc.runtimeType}');
    _key(change.nextState);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    error.blog(
      tag: '${bloc.runtimeType}',
      level: LogEnum.error,
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  /// The language and the price series, the two keys that change at run time.
  void _key(Object? state) {
    final keys = switch (state) {
      final Locale locale => {'language': locale.toLanguageTag()},
      final PriceSeriesState series => {'pvpc_series': series.selected.code},
      _ => null,
    };
    if (keys != null) unawaited(crash.setKeys(keys));
  }
}
