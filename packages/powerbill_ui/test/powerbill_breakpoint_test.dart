import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

PowerbillBreakpoint at(double width) =>
    PowerbillBreakpoint.resolve(Size(width, 844));

void main() {
  group('resolving a width class', () {
    test('classifies the sizes real devices report', () {
      expect(at(320), PowerbillBreakpoint.phoneCompact); // SE, 1st gen
      expect(at(375), PowerbillBreakpoint.phoneCompact); // SE, 3rd gen
      expect(at(390), PowerbillBreakpoint.phoneMedium); // design baseline
      expect(at(430), PowerbillBreakpoint.phoneLarge); // Pro Max
      expect(at(768), PowerbillBreakpoint.tablet); // iPad portrait
      expect(at(1440), PowerbillBreakpoint.desktop); // macOS window
    });

    test('every width lands somewhere', () {
      // The tuple this replaced used `< 600` / `> 600` / `>= 1200`, so a
      // screen exactly 600 wide matched none of the three and the layout
      // fell through to whatever the comparison happened to produce.
      for (var width = 200.0; width <= 2000; width += 0.5) {
        expect(
          () => at(width),
          returnsNormally,
          reason: '$width had no class',
        );
      }
      expect(at(600), PowerbillBreakpoint.tablet);
      expect(at(1200), PowerbillBreakpoint.desktop);
    });

    test('is decided by width, not orientation', () {
      // A phone held sideways is 844 wide, which is genuinely tablet-width.
      expect(
        PowerbillBreakpoint.resolve(const Size(844, 390)),
        PowerbillBreakpoint.tablet,
      );
    });
  });

  group('navigation', () {
    test('phones get the bottom bar and wider screens get the rail', () {
      // The 600 cutoff the nav bar and body already used, unchanged.
      expect(at(599).usesNavigationRail, isFalse);
      expect(at(600).usesNavigationRail, isTrue);
    });

    test('exactly one of the two is ever shown', () {
      for (final breakpoint in PowerbillBreakpoint.values) {
        expect(breakpoint.isHandset, isNot(breakpoint.usesNavigationRail));
      }
    });
  });

  group('layout tokens', () {
    test('phones fill the screen and wider screens cap', () {
      expect(PowerbillLayout.of(at(390)).contentMaxWidth, isNull);
      expect(
        PowerbillLayout.of(at(768)).contentMaxWidth,
        PowerbillLayout.readableWidth,
      );
    });

    test('rows stay above the platform minimum touch target', () {
      for (final breakpoint in PowerbillBreakpoint.values) {
        expect(
          PowerbillLayout.of(breakpoint).rowMinHeight,
          greaterThanOrEqualTo(48),
          reason: '$breakpoint rows would be hard to hit',
        );
      }
    });

    test('spacing never shrinks as the screen grows', () {
      const order = [
        PowerbillBreakpoint.phoneCompact,
        PowerbillBreakpoint.phoneMedium,
        PowerbillBreakpoint.phoneLarge,
        PowerbillBreakpoint.tablet,
        PowerbillBreakpoint.desktop,
      ];
      for (var i = 1; i < order.length; i++) {
        expect(
          PowerbillLayout.of(order[i]).margin,
          greaterThanOrEqualTo(PowerbillLayout.of(order[i - 1]).margin),
          reason: '${order[i]} has a tighter margin than ${order[i - 1]}',
        );
      }
    });
  });
}
