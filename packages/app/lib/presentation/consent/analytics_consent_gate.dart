import 'dart:async';

import 'package:app/presentation/consent/analytics_consent.dart';
import 'package:app/presentation/consent/haptic_cue_prompt.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

/// Puts the analytics question once, after the first frame.
///
/// After the frame rather than during build: showing a modal while the tree is
/// still being built throws, and the dashboard is the first place with a
/// Navigator and a Scaffold under it.
///
/// Stateful only to hold the "already ran this session" flag. The stored
/// preference stops it recurring across launches; this stops it recurring
/// across rebuilds before that write lands.
class AnalyticsConsentGate extends StatefulWidget {
  /// Wraps [child] and asks once.
  const AnalyticsConsentGate({required this.child, super.key});

  /// The screen underneath.
  final Widget child;

  @override
  State<AnalyticsConsentGate> createState() => _AnalyticsConsentGateState();
}

class _AnalyticsConsentGateState extends State<AnalyticsConsentGate> {
  bool _asked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_asked || !mounted) return;
      _asked = true;
      unawaited(_askOnce());
    });
  }

  /// Both questions, one launch apart and never at once.
  ///
  /// Analytics has to be put before anything is collected, so it goes on the
  /// first run and cannot wait. The haptic cue is an offer rather than a
  /// question, and it keeps.
  ///
  /// It used to follow immediately, which put two sheets between a fresh
  /// install and the price it was opened for. The second one asks about a
  /// feature nobody has the context for yet, since they have not seen a price
  /// band to feel. So it waits for a launch with nothing else to ask.
  ///
  /// Whether this is that launch is already recorded: the analytics question
  /// having been put before means this is not the first run. Read before
  /// asking, because asking is what writes it.
  ///
  /// Both still happen once each, and the cue is still reachable from
  /// Settings by anyone who does not wait around for the offer.
  Future<void> _askOnce() async {
    final preferences = context.read<PreferencesDataSource>();
    final firstRun =
        !(preferences.read<bool>(PreferencesEnum.analyticsAsked.cachedName) ??
            false);

    await askAboutAnalyticsOnce(context, preferences: preferences);
    if (firstRun || !mounted) return;
    await offerHapticCueOnce(context, preferences: preferences);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
