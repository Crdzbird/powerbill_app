import 'package:app/presentation/day_trend/widgets/trend_price_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The bar is how the list stops being twenty-four numbers you have to hold in
/// your head. Length carries the value, so it has to be a length even at the
/// cheapest hour of the day.
void main() {
  Future<Size> barSize(WidgetTester tester, double fraction) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 300,
            child: TrendPriceBar(fraction: fraction, colour: Colors.green),
          ),
        ),
      ),
    );
    // The filled half is the fraction-sized box; the track behind it always
    // spans the full width.
    return tester.getSize(find.byType(FractionallySizedBox));
  }

  testWidgets('the cheapest hour still draws something', (tester) async {
    final size = await barSize(tester, 0);
    expect(
      size.width,
      greaterThan(0),
      reason: 'a zero-width bar reads as a broken row, not a cheap one',
    );
  });

  testWidgets('a dearer hour draws a longer bar', (tester) async {
    final cheap = await barSize(tester, 0.1);
    final dear = await barSize(tester, 0.9);
    expect(dear.width, greaterThan(cheap.width));
  });

  testWidgets('the dearest hour does not overflow its track', (tester) async {
    final size = await barSize(tester, 1);
    expect(size.width, lessThanOrEqualTo(300));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a fraction outside the range still draws a bar', (tester) async {
    // Nothing should feed it these. NaN is the one that matters: clamp lets it
    // through, and a NaN width lays out to nothing without raising anything,
    // so the bar would just quietly stop being there.
    for (final fraction in [-1.0, 2.0, double.nan]) {
      final size = await barSize(tester, fraction);
      expect(tester.takeException(), isNull, reason: 'threw on $fraction');
      expect(size.width.isNaN, isFalse, reason: '$fraction gave a NaN width');
      expect(size.width, greaterThan(0), reason: '$fraction drew nothing');
    }
  });
}
