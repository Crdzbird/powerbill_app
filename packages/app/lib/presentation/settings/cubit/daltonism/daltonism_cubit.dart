import 'dart:async';

import 'package:daltonism/daltonism.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class DaltonismCubit extends Cubit<DaltonismEnum> {
  DaltonismCubit(DaltonismDatasource daltonismDatasource)
    : _daltonismDatasource = daltonismDatasource,
      super(daltonismDatasource.daltonism) {
    listen();
  }

  final DaltonismDatasource _daltonismDatasource;
  late final StreamSubscription<DaltonismEnum?>? _daltonismStream;

  void listen() {
    _daltonismStream = _daltonismDatasource.daltonismStream.listen(
      (data) => emit(data ?? DaltonismEnum.none),
    );
  }

  Future<void> change(String? daltonicType) async {
    if (daltonicType == null || daltonicType.isEmpty) return;
    await _daltonismDatasource.change(daltonicType);
    emit(_daltonismDatasource.daltonism);
  }

  @override
  Future<void> close() {
    _daltonismStream?.cancel();
    return super.close();
  }
}
