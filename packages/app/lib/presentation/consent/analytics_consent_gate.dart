import 'dart:async';

import 'package:app/presentation/consent/analytics_consent.dart';
import 'package:app/presentation/consent/analytics_consent_migration.dart';
import 'package:app/presentation/consent/haptic_cue_prompt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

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

  /// Both questions, in order and never at once.
  ///
  /// Awaited rather than fired together: two sheets racing for the same
  /// Navigator on first launch means one lands on top of the other, and the
  /// one underneath is answered by a tap meant for the one above.
  ///
  /// Analytics first because it is about consent and has to be put before
  /// anything is collected; the haptic offer is an accessibility feature and
  /// keeps.
  Future<void> _askOnce() async {
    final preferences = context.read<PreferencesDataSource>();
    // Before the question, not after: an install that already answered is
    // never asked again, so the repair is the only thing that reaches it.
    await repairAnalyticsConsentOnce(context, preferences: preferences);
    if (!mounted) return;
    await askAboutAnalyticsOnce(context, preferences: preferences);
    if (!mounted) return;
    await offerHapticCueOnce(context, preferences: preferences);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
