import 'package:bloc/bloc.dart';
import 'package:local_package_info/local_package_info.dart';

final class LocalPackageCubit extends Cubit<LocalDevice> {
  LocalPackageCubit(LocalPackageInfoDatasource localPackageInfoDatasource)
    : _localPackageInfoDatasource = localPackageInfoDatasource,
      super(localPackageInfoDatasource.localDevice());

  final LocalPackageInfoDatasource _localPackageInfoDatasource;

  void refresh() => emit(_localPackageInfoDatasource.localDevice());
}
