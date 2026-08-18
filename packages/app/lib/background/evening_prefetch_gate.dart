import 'dart:async';

import 'package:app/background/evening_prefetch.dart';
import 'package:app/presentation/settings/cubit/alerts/other_day_alerts.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Gives [EveningPrefetch] a clock, for as long as the app is alive.
///
/// Three triggers, because no single one covers the ways an evening actually
/// goes:
///
///   * **on start** — the app opened after ten and tomorrow is not cached yet;
///   * **on resume** — it was open at nine, backgrounded, and came back at
///     eleven, by which point any timer has long since been suspended;
///   * **on the timer** — it is sitting open across the boundary, which is the
///     only case where nothing else would ever fire.
///
/// ## What this deliberately is not
///
/// It is not a background job. Nothing here runs with the app closed: iOS
/// hands out background time when it feels like it and never on a wall-clock
/// promise, and the app carries no scheduler dependency to lean on. So this
/// prefetches on the next occasion the user gives it, which in practice is
/// most evenings and always before they can see a stale day — and the ordinary
/// on-demand fetch is still there behind it as the floor.
///
/// The one place a real background wake already exists is the home-screen
/// widget's own alarm, which is Android-only and belongs to the widget.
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
    // eleven, so coming back is its own trigger rather than a re-arm.
    // Fire and forget: nothing here reports back, and a lifecycle
    // callback cannot await.
    if (state == AppLifecycleState.resumed) unawaited(_sweep());
  }

  /// Runs the prefetch if it is due, then arms the next boundary.
  Future<void> _sweep() async {
    if (!mounted) return;
    final fetched = await EveningPrefetch(
      context.read<PowerbillRepository>(),
    ).run();
    if (!mounted) return;

    // Only when a day actually landed. This is the one moment the app knows
    // something the reader cannot find out by opening it, because they would
    // have to think to open it.
    final alerts = context.read<PriceAlertsCubit>();
    if (fetched) alerts.announceTomorrow(l10n: context.l10n);
    // Asked every sweep rather than only after a fetch: a Sunday evening is
    // due one whether or not tomorrow's prices happened to be missing.
    alerts.announceWeekly(l10n: context.l10n);

    _timer?.cancel();
    final wait = EveningPrefetch.untilWindow(DateTime.now());
    // Zero means the window is already open and this sweep has just used it;
    // the next one is tomorrow evening, and a resume will beat it there.
    if (wait > Duration.zero) _timer = Timer(wait, _sweep);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
