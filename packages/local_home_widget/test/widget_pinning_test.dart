import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';

/// The two platforms are genuinely different here: Android can pin the widget
/// through a system dialog, iOS offers an app no way to place its own widget
/// at all. A caller that treats them alike ships a button that silently does
/// nothing on one of them.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('home_widget');
  final calls = <String>[];

  void answer(Future<Object?>? Function(MethodCall call) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) {
          calls.add(call.method);
          return handler(call);
        });
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    calls.clear();
  });

  test('a platform that can pin says so', () async {
    answer((_) async => true);
    expect(await WidgetPinning.canPin(), isTrue);
  });

  test('iOS answers false, and that is not an error', () async {
    // The plugin returns false there; the caller is expected to explain the
    // manual steps rather than offer a button.
    answer((_) async => false);
    expect(await WidgetPinning.canPin(), isFalse);
  });

  test('a null answer is treated as cannot', () async {
    answer((_) async => null);
    expect(await WidgetPinning.canPin(), isFalse);
  });

  test('no plugin at all is treated as cannot, not as a crash', () async {
    // A settings screen must not throw because a launcher answered oddly.
    expect(await WidgetPinning.canPin(), isFalse);
  });

  test('pinning names the App Group before asking', () async {
    // The widget reads its payload from that container; asking to pin without
    // naming it first is how the plugin fails on iOS.
    answer((_) async => null);

    await WidgetPinning.pin();

    expect(
      calls.indexOf('setAppGroupId'),
      lessThan(calls.indexOf('requestPinWidget')),
    );
  });

  test('the pin request names the provider Android matches on', () async {
    String? qualified;
    answer((call) async {
      if (call.method == 'requestPinWidget') {
        qualified = (call.arguments as Map)['qualifiedAndroidName'] as String?;
      }
      return null;
    });

    await WidgetPinning.pin();

    expect(qualified, 'ni.devotion.powerbill.PowerbillWidgetProvider');
  });
}
