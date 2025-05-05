import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:power_bill/presentation/settings/widgets/onesignal/onesignal_tile.dart';

class OnesignalBuilder extends StatelessWidget {
  const OnesignalBuilder({super.key, OnesignalCubit? oneSignalCubit})
    : _oneSignalCubit = oneSignalCubit,
      super();

  final OnesignalCubit? _oneSignalCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value:
          _oneSignalCubit ??
          OnesignalCubit(
            context.read<OneSignalNotifyDatasource>(),
            context.read<DevicePermissionDatasource>(),
          ),
      child: const OnesignalTile(),
    );
  }
}
