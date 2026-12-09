import 'dart:async';

import 'package:flutter/widgets.dart';

/// Keeps the screen's idea of "now" current, and shows nothing.
///
/// The tick re-resolves which interval is playing, so the price and its band
/// move on at the top of the hour, and the day on screen is replaced once it
/// is over. Nothing else reads the instant, and the cubit emits only when the
/// interval changes, so ten seconds is the furthest the screen can lag.
///
/// The tick calls [onTick] directly rather than rebuilding, so an unchanged
/// interval costs a timer wake-up and no frame. It stops while the app is in
/// the background, where a timer would keep waking the device for nothing,
/// and checks at once on return.
final class TariffTicker extends StatefulWidget {
  /// Ticks [onTick] around [child].
  const factory TariffTicker({
    required ValueSetter<DateTime> onTick,
    required Widget child,
    Key? key,
  }) = TariffTicker._;

  const TariffTicker._({required this.onTick, required this.child, super.key});

  /// Called with each instant.
  final ValueSetter<DateTime> onTick;

  /// What is drawn. The ticker itself has no appearance.
  final Widget child;

  @override
  State<TariffTicker> createState() => _TariffTickerState();
}

final class _TariffTickerState extends State<TariffTicker> {
  static const Duration _every = Duration(seconds: 10);

  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _resume, onHide: _stop);
    _run();
  }

  void _run() => _timer = Timer.periodic(_every, (_) => _tick());

  void _resume() {
    _stop();
    _tick();
    _run();
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _tick() => widget.onTick(DateTime.now());

  @override
  void dispose() {
    _stop();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
