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
  late final StreamSubscription<DaltonismEnum>? _daltonismStream;

  void listen() {
    _daltonismStream = _daltonismDatasource.daltonismStream.listen(emit);
  }

  Future<void> change(String? daltonicType) async {
    if (daltonicType == null || daltonicType.isEmpty) return;
    final type = DaltonismEnum.fromId(daltonicType);
    await _daltonismDatasource.changeDaltonism(type);
    emit(_daltonismDatasource.daltonism);
  }

  @override
  Future<void> close() async {
    // Awaited so a late event cannot arrive after the cubit closes.
    await _daltonismStream?.cancel();
    return await super.close();
  }
}
