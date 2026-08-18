import 'dart:async';

import 'package:app/background/evening_prefetch.dart';
import 'package:app/background/strings_for.dart';
import 'package:app/presentation/settings/cubit/alerts/other_day_alerts.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Gives [EveningPrefetch] a clock, for as long as the app is alive.
///
/// Three triggers, because no single one covers the ways an evening actually
/// goes:
///
///   * **on start** — the app opened after ten and tomorrow is not cached yet;
///   * **on resume** — it was open at nine and came back at eleven, by which
///     point any timer has long since been suspended;
///   * **on the timer** — it is sitting open across the boundary, the one case
///     where nothing else would fire.
///
/// ## What this deliberately is not
///
/// It is not a background job. Nothing here runs with the app closed: iOS
/// hands out background time when it feels like it and never on a wall-clock
/// promise, and the app carries no scheduler dependency. So this prefetches on
/// the next occasion the user gives it, which in practice is most evenings and
/// always before they can see a stale day, with the ordinary on-demand fetch
/// behind it as the floor. The one real background wake is the home-screen
/// widget's own alarm, which is Android-only and belongs to the widget.
///
/// Being above `MaterialApp` also means no `Localizations` here, so the two
/// announcements load their strings rather than reading this context.
class EveningPrefetchGate extends StatefulWidget {
  const EveningPrefetchGate({required this.child, super.key});

  /// The app underneath.
  final Widget child;

  @override
  State<EveningPrefetchGate> createState() => _EveningPrefetchGateState();
}

class _EveningPrefetchGateState extends State<EveningPrefetchGate>
    with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // After the first frame: this sits above the providers' consumers, and
    // reading a repository during initState is reading it mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) => _sweep());
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // A timer scheduled at nine does not survive being backgrounded until
    // eleven, so coming back is its own trigger rather than a re-arm. Fire and
    // forget: a lifecycle callback cannot await.
    if (state == AppLifecycleState.resumed) unawaited(_sweep());
  }

  /// Runs the prefetch if it is due, then arms the next boundary.
  Future<void> _sweep() async {
    if (!mounted) return;
    final fetched = await EveningPrefetch(
      context.read<PowerbillRepository>(),
    ).run();
    if (!mounted) return;

    // Loaded, not read off this context: see the class doc.
    final l10n = await stringsFor(context.read<LanguageCubit>().state);
    if (!mounted) return;

    final alerts = context.read<PriceAlertsCubit>();
    // Tomorrow only when a day actually landed. The Sunday summary on every
    // sweep, since it is due whether or not tomorrow happened to be missing.
    if (fetched) alerts.announceTomorrow(l10n: l10n);
    alerts.announceWeekly(l10n: l10n);

    _timer?.cancel();
    final wait = EveningPrefetch.untilWindow(DateTime.now());
    // Zero means the window is already open and this sweep has just used it;
    // the next one is tomorrow evening, and a resume will beat it there.
    if (wait > Duration.zero) _timer = Timer(wait, _sweep);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
