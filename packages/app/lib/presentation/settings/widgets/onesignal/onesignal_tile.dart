import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// One switch per push notification topic the backend offers.
///
/// ## Built from the catalogue, not from a local list
///
/// The rows come from `GET /api/subscriptions/topics`. The app used to hold
/// its own enum of six topics, of which the live service accepts three — two
/// of the rest were near-misses (`window` for `cheapest_window`, `spike` for
/// `price_spike`) that no compiler could catch, because they are strings the
/// server matches rather than symbols it shares. A hard-coded list can only
/// be wrong in one of two directions, and that one was wrong in both.
///
/// The description is the server's, already in the app's language, and it is
/// the only user-facing text the endpoint sends — so it labels the switch.
/// There is no title to pair it with, and inventing one client-side would put
/// the app back in the business of keeping a parallel copy.
///
/// ## Writes are whole-state
///
/// Every switch writes through [OnesignalCubit.setTopic], which sends the
/// **full** topic set in one `POST` each time. Flipping one therefore
/// re-asserts the others rather than clearing them, and a retry after a
/// failed write is safe.
class OnesignalTile extends StatelessWidget {
  const OnesignalTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnesignalCubit, OnesignalState>(
      builder: (bContext, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (state.error != null)
              ListTile(
                leading: Icon(
                  Icons.cloud_off,
                  color: bContext.colorScheme.error,
                ),
                title: Text(
                  bContext.l10n.notificationsUnavailable,
                  style: bContext.textTheme.labelMedium?.copyWith(
                    color: bContext.colorScheme.error,
                  ),
                ),
              ),
            for (final topic in state.catalogue)
              _TopicSwitch(
                description: topic.description,
                value: state.isOn(topic.name),
                enabled: !state.isBusy,
                topic: topic.name,
              ),
          ],
        );
      },
    );
  }
}

class _TopicSwitch extends StatelessWidget {
  const _TopicSwitch({
    required this.description,
    required this.value,
    required this.enabled,
    required this.topic,
  });

  final String description;
  final bool value;
  final bool enabled;

  /// The wire name, sent back untouched.
  final String topic;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(description, style: context.textTheme.bodyMedium),
      // Disabled while a write is in flight: the switch reflects what the
      // server confirmed, so letting it be tapped again mid-write would show
      // a state that does not exist yet.
      onChanged: enabled
          ? (checked) => context.read<OnesignalCubit>().setTopic(
              topic,
              enabled: checked,
            )
          : null,
      value: value,
      applyCupertinoTheme: context.isApple,
    );
  }
}
