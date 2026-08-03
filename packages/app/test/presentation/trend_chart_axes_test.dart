import 'package:app/presentation/day_trend/widgets/trend_chart_axes.dart';
import 'package:flutter_test/flutter_test.dart';

/// The gridlines and the price labels are drawn from the same interval. If it
/// is not a round number the labels read €0.0985; if the two ever use
/// different numbers the lines sit between the prices instead of on them.
void main() {
  group('horizontalInterval', () {
    test('lands on a step people count in', () {
      // A normal day, roughly six to twenty-two cents.
      expect(horizontalInterval(0.056, 0.226), 0.05);
      // A flat, cheap day.
      expect(horizontalInterval(0.010, 0.014), 0.001);
      // A day with a spike.
      expect(horizontalInterval(0.02, 0.62), 0.2);
    });

    test('divides the range into few enough lines to read', () {
      for (final (min, max) in const [
        (0.056, 0.226),
        (0.0, 1.0),
        (-0.05, 0.30),
        (0.10, 0.11),
      ]) {
        final step = horizontalInterval(min, max);
        final lines = (max - min) / step;
        expect(
          lines,
          lessThanOrEqualTo(6),
          reason: 'too many gridlines between $min and $max',
        );
        expect(lines, greaterThan(1), reason: 'too few between $min and $max');
      }
    });

    test('survives a day with no spread at all', () {
      // Every hour priced identically would otherwise divide by zero.
      expect(horizontalInterval(0.1, 0.1), greaterThan(0));
    });

    test('handles a range that runs below zero', () {
      // Wholesale prices go negative when Spanish solar output is high.
      expect(horizontalInterval(-0.04, 0.12), greaterThan(0));
    });
  });
}
