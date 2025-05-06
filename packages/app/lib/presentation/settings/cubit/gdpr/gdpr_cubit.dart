import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_gdpr/local_gdpr.dart';

final class GdprCubit extends Cubit<bool> {
  GdprCubit(GdprLocalDatasource gdprLocalDatasource)
    : _gdprLocalDatasource = gdprLocalDatasource,
      super(gdprLocalDatasource.isAutomaticDataCollectionEnabled);
  final GdprLocalDatasource _gdprLocalDatasource;

  Future<void> enableGdpr() async {
    await _gdprLocalDatasource.enableAutomaticDataCollectionEnabled();
    emit(true);
  }

  Future<void> disableGdpr() async {
    await _gdprLocalDatasource.disableAutomaticDataCollectionEnabled();
    emit(false);
  }
}
