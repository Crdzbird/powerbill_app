import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The two push notification switches.
///
/// Both write through [OnesignalCubit.setTopic], which sends the **full**
/// topic set in one `POST` every time. Flipping either switch therefore
/// re-asserts the other's current value rather than clearing it, and a retry
/// after a failed write is safe.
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
            _TopicSwitch(
              title: bContext.l10n.lowestFareNotification,
              subtitle: bContext.l10n.descriptionLowestFareNotification,
              value: state.lowestFare,
              enabled: !state.isBusy,
              topic: SubscriptionTopic.lowestFare,
            ),
            _TopicSwitch(
              title: bContext.l10n.aboveAvgNotification,
              subtitle: bContext.l10n.descriptionAboveAvgNotification,
              value: state.aboveAvg,
              enabled: !state.isBusy,
              topic: SubscriptionTopic.aboveAvg,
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
