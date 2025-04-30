import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_preferences/local_preferences.dart';

part 'daltonism.dart';

sealed class DaltonismDatasource {
  Future<void> change(String colorBlindnessType);
  DaltonismEnum get daltonism;
  Stream<DaltonismEnum?> get daltonismStream;
}
