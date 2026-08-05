import 'dart:async';

import 'package:app/presentation/consent/analytics_consent.dart';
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
      unawaited(
        askAboutAnalyticsOnce(
          context,
          preferences: context.read<PreferencesDataSource>(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
