import 'dart:async';

import 'package:app/background/push/alert_channels.dart';
import 'package:app/background/push/push_background_handler.dart';
import 'package:app/models/alerts/alert_topics.dart';
import 'package:app/presentation/app/push/alert_services.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_state.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification/local_notification.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Keeps the push side of alerts in step with the app while it runs.
///
/// Under `Localizations`, since channel names, topics and foreground alerts
/// follow the language shown. Topics sync on start, on resume, and when a
/// broadcast switch, the series or the language changes.
class PushScope extends StatefulWidget {
  const PushScope({required this.child, super.key});

  final Widget child;

  @override
  State<PushScope> createState() => _PushScopeState();
}

class _PushScopeState extends State<PushScope> with WidgetsBindingObserver {
  late final AlertServices _services = context.read<AlertServices>();
  StreamSubscription<RemoteMessage>? _foreground;
  String? _language;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _foreground = _services.fcm.foreground.listen(_deliver);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final language = Localizations.localeOf(context).languageCode;
    if (language == _language) return;
    _language = language;
    unawaited(
      _services.notifications.createChannels(AlertChannels.all(context.l10n)),
    );
    unawaited(_sync());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_sync());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_foreground?.cancel());
    super.dispose();
  }

  Future<void> _sync() => _services.topics.sync(
    AlertTopics.desired(
      enabled: context.read<PriceAlertsCubit>().state.broadcasts,
      series: context.read<PriceSeriesCubit>().state.selected.code,
      language: _language ?? AlertTopics.fallbackLanguage,
    ),
  );

  void _deliver(RemoteMessage message) => unawaited(
    deliverInBackground(
      message.data,
      preferences: _services.preferences,
      notifications: _services.notifications,
      language: _language ?? AlertTopics.fallbackLanguage,
    ),
  );

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<PriceAlertsCubit, PriceAlertsState>(
        listenWhen: (before, after) =>
            !setEquals(before.broadcasts, after.broadcasts),
        listener: (_, _) => unawaited(_sync()),
      ),
      BlocListener<PriceSeriesCubit, PriceSeriesState>(
        listenWhen: (before, after) => before.selected != after.selected,
        listener: (_, _) => unawaited(_sync()),
      ),
    ],
    child: widget.child,
  );
}
