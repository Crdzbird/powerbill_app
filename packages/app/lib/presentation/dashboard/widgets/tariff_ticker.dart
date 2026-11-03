import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Keeps the screen's idea of "now" current, and shows nothing.
///
/// ## Why the clock went
///
/// This replaces a widget that rendered `13:08:42` under the date in the
/// navigation bar and ticked it every second. The status bar two millimetres
/// above it already shows the time, to the minute, because that is the
/// precision anyone wants it to; a second counter in app chrome is motion
/// with nothing to say, and on a screen whose subject is a price it was the
/// only thing moving.
///
/// The tick itself had to stay. It is what re-resolves which interval is
/// playing, so without it the price and its band would go stale at the top of
/// the hour until something else rebuilt the screen.
///
/// ## Why ten seconds
///
/// It used to be one, which is what rendering seconds demanded. Nothing reads
/// the instant now except the interval match, which only changes on an
/// interval boundary, and the cubit does not emit when the match is unchanged.
/// Ten seconds is the furthest the screen can be behind the hour and is a
/// tenth of the rebuilds.
final class TariffTicker extends StatelessWidget {
  /// Creates the ticker around [child].
  const TariffTicker({required this.onTick, required this.child, super.key});

  /// Called with each instant, after the frame it arrived in.
  final ValueSetter<DateTime> onTick;

  /// What is drawn. The ticker itself has no appearance.
  final Widget child;

  /// Seconds between ticks.
  static const int _seconds = 10;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DateTime>(
      stream: context.read<LocalTimerDatasource>().watchTimer(
        _seconds,
        noUtc: true,
      ),
      builder: (bContext, snapshot) {
        final instant = snapshot.data;
        if (instant != null) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => onTick(instant),
          );
        }
        return child;
      },
    );
  }
}
