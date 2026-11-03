import 'dart:async';

import 'package:app/background/release_lookup.dart';
import 'package:app/presentation/consent/analytics_consent.dart';
import 'package:app/presentation/consent/haptic_cue_prompt.dart';
import 'package:app/presentation/update/update_prompt.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

/// Everything this app may put in front of somebody on launch, in order.
///
/// One place, because the ordering is the whole problem. Each prompt is
/// reasonable on its own and a fresh install once opened two of them stacked
/// over a dashboard nobody had read yet.
///
/// After the first frame rather than during build: showing a modal while the
/// tree is still being built throws, and this is the first place with a
/// Navigator and a Scaffold under it.
///
/// Stateful only to hold the "already ran this session" flag. The stored
/// preferences stop each prompt recurring across launches; this stops them
/// recurring across rebuilds before those writes land.
class LaunchPromptGate extends StatefulWidget {
  /// Wraps [child] and asks what this launch has earned the right to ask.
  const LaunchPromptGate({
    required this.child,
    required this.lookup,
    super.key,
  });

  /// The screen underneath.
  final Widget child;

  /// Where a newer release is looked for. Passed in rather than built here,
  /// because what can answer depends on the platform and on the build's own
  /// store id, and a test should be able to say "nothing".
  final ReleaseLookup lookup;

  @override
  State<LaunchPromptGate> createState() => _LaunchPromptGateState();
}

class _LaunchPromptGateState extends State<LaunchPromptGate> {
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

  /// At most one prompt a launch, and the most pressing one first.
  ///
  /// Analytics has to be put before anything is collected, so it goes on the
  /// first run and cannot wait. The haptic cue is an offer rather than a
  /// question and asks about a feature nobody has the context for until they
  /// have seen a price band, so it waits for a launch with nothing else to
  /// ask. The update offer waits behind both: an update will still be there
  /// next launch, and a release nobody has been told about is a smaller
  /// problem than three sheets between a tap and a price.
  ///
  /// Each test reads the record before the prompt that writes it, because
  /// asking is what marks it as asked.
  Future<void> _askOnce() async {
    final preferences = context.read<PreferencesDataSource>();
    final firstRun = !_done(preferences, PreferencesEnum.analyticsAsked);

    await askAboutAnalyticsOnce(context, preferences: preferences);
    if (firstRun || !mounted) return;

    final cueAsked = _done(preferences, PreferencesEnum.hapticCuesAsked);
    await offerHapticCueOnce(context, preferences: preferences);
    if (!cueAsked || !mounted) return;

    await offerUpdateOnce(
      context,
      preferences: preferences,
      lookup: widget.lookup,
    );
  }

  bool _done(PreferencesDataSource preferences, PreferencesEnum key) =>
      preferences.read<bool>(key.cachedName) ?? false;

  @override
  Widget build(BuildContext context) => widget.child;
}
