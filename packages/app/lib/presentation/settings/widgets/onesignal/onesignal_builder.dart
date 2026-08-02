import 'dart:async';

import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:app/presentation/settings/widgets/onesignal/onesignal_tile.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Hosts the notification switches and refreshes them on entry.
///
/// Uses the app-wide [OnesignalCubit] that `AppScreen` provides rather than
/// building its own — a second instance would miss `init()` and would keep its
/// own, diverging copy of the subscription state.
///
/// `oneSignalCubit` is an override for tests.
class OnesignalBuilder extends StatefulWidget {
  const OnesignalBuilder({super.key, OnesignalCubit? oneSignalCubit})
    : _oneSignalCubit = oneSignalCubit;

  final OnesignalCubit? _oneSignalCubit;

  @override
  State<OnesignalBuilder> createState() => _OnesignalBuilderState();
}

class _OnesignalBuilderState extends State<OnesignalBuilder> {
  late final OnesignalCubit _cubit =
      widget._oneSignalCubit ?? context.read<OnesignalCubit>();

  @override
  void initState() {
    super.initState();
    // Re-read the backend each time the screen opens, so the switches show
    // what is actually stored rather than whatever this process last saw.
    unawaited(_cubit.load());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(value: _cubit, child: const OnesignalTile());
  }
}
