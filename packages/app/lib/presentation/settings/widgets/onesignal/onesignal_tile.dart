import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/subscription_topic_extension.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// One switch per push notification topic.
///
/// Every switch writes through [OnesignalCubit.setTopic], which sends the
/// **full** topic set in one `POST` each time. Flipping one therefore
/// re-asserts all the others rather than clearing them, and a retry after a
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
            // Walked from the enum, so a topic the backend gains needs no
            // change here beyond describing it.
            for (final topic in SubscriptionTopic.values)
              _TopicSwitch(
                title: topic.title(bContext.l10n),
                subtitle: topic.description(bContext.l10n),
                value: state.isOn(topic),
                enabled: !state.isBusy,
                topic: topic,
              ),
          ],
        );
      },
    );
  }
}

class _TopicSwitch extends StatelessWidget {
  const _TopicSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.enabled,
    required this.topic,
  });

  final String title;
  final String subtitle;
  final bool value;
  final bool enabled;
  final SubscriptionTopic topic;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(title, style: context.textTheme.bodyMedium),
      subtitle: Text(subtitle, style: context.textTheme.labelMedium),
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
