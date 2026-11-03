import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A source's day as a span on the shared axis: cheapest to dearest, with the
/// average marked.
///
/// Nine five-decimal figures in three cards do not compare at a glance. Drawn
/// against one axis, the wholesale market's longer reach and the regulated
/// tariffs' near-identical spans are the first thing seen. The average is a
/// ringed dot, the same "here" mark the dashboard uses.
final class SourceRangeBar extends StatelessWidget {
  const SourceRangeBar({
    required this.low,
    required this.average,
    required this.high,
    required this.axis,
    super.key,
  });

  final double low;
  final double average;
  final double high;

  final ({double min, double max}) axis;

  static const double _height = 18;
  static const double _track = 8;
  static const double _dot = 14;

  double _at(double value) {
    final width = axis.max - axis.min;
    if (width <= 0) return 0.5;
    return ((value - axis.min) / width).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final prices = PricePositioning.of(context);
    final rounded = BorderRadius.circular(PowerbillRadius.full);
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (lContext, constraints) {
          final width = constraints.maxWidth;
          final from = _at(low) * width;
          final span = ((_at(high) - _at(low)) * width).clamp(_track, width);
          final mark = (_at(average) * width - _dot / 2).clamp(
            0.0,
            width - _dot,
          );
          return Stack(
            children: [
              Positioned.fill(
                child: Center(
                  child: Container(
                    height: _track,
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainerHighest,
                      borderRadius: rounded,
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                start: from.clamp(0.0, width - span),
                width: span,
                top: (_height - _track) / 2,
                height: _track,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: rounded,
                    gradient: LinearGradient(
                      colors: [prices.cheap, prices.average, prices.top],
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                start: mark,
                top: (_height - _dot) / 2,
                width: _dot,
                height: _dot,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSurface,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: context.colorScheme.surface,
                      width: 3,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
