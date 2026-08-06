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
    // Both, each time the screen opens: the catalogue says which switches
    // exist and the subscription says where they sit. The catalogue first so
    // a slow subscription read does not leave the section empty, and neither
    // awaits the other — they are independent calls.
    unawaited(_cubit.loadCatalogue());
    unawaited(_cubit.load());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(value: _cubit, child: const OnesignalTile());
  }
}
