import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';

/// Two hourly intervals starting at [hour] UTC on the first of August.
List<IntervalInput> hours(List<String> amounts, {int hour = 22}) => [
  for (var i = 0; i < amounts.length; i++)
    (
      startsAt: DateTime.utc(2026, 8, 1, hour + i),
      endsAt: DateTime.utc(2026, 8, 1, hour + i + 1),
      label: '$i',
      amount: amounts[i],
      value: Decimal.parse(amounts[i]),
    ),
];

WidgetPayload payload({
  int minute = 0,
  String day = '2026-08-02',
  List<IntervalInput> tomorrow = const [],
  String cheap = 'Barato',
  String separator = ',',
}) => WidgetPayloadBuilder.build(
  day: day,
  unit: 'EUR/kWh',
  intervals: hours(['0.10', '0.20']),
  updatedAt: DateTime.utc(2026, 8, 1, 22, minute),
  bandLabels: {'cheap': cheap},
  tomorrow: tomorrow,
  tomorrowDay: '2026-08-03',
  decimalSeparator: separator,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const plugin = MethodChannel('home_widget');
  final store = <String, Object?>{};
  final sent = <String>[];
  var redraws = 0;

  HomeWidgetPublisher publisher() => HomeWidgetPublisher(
    iOSAppGroupId: 'group.test',
    onPublished: (encoded) async => sent.add(encoded),
  );

  setUp(() {
    store.clear();
    sent.clear();
    redraws = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(plugin, (call) async {
          final args = call.arguments as Map<Object?, Object?>? ?? {};
          final id = args['id'] as String? ?? '';
          if (call.method == 'saveWidgetData') store[id] = args['data'];
          if (call.method == 'getWidgetData') return store[id];
          if (call.method == 'updateWidget') redraws++;
          return true;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(plugin, null);
  });

  test('a republish that differs only in its time is skipped', () async {
    await publisher().publish(payload());
    await publisher().publish(payload(minute: 5));

    expect(redraws, 1);
    expect(sent, hasLength(1));
  });

  test('is skipped by a publisher made in another isolate too', () async {
    await publisher().publish(payload());
    await const HomeWidgetPublisher(
      iOSAppGroupId: 'group.test',
    ).publish(payload());

    expect(redraws, 1);
  });

  test('a new day, tomorrow, words or separator still publish', () async {
    await publisher().publish(payload());
    await publisher().publish(payload(day: '2026-08-03'));
    await publisher().publish(payload(tomorrow: hours(['0.30'], hour: 0)));
    await publisher().publish(payload(cheap: 'Cheap'));
    await publisher().publish(payload(cheap: 'Cheap', separator: '.'));

    expect(redraws, 5);
    expect(sent, hasLength(5));
  });

  test('an unreadable stored value is replaced', () async {
    store[HomeWidgetPublisher.payloadKey] = 'not json';

    await publisher().publish(payload());

    expect(redraws, 1);
    expect(store[HomeWidgetPublisher.payloadKey], payload().encode());
  });
}
