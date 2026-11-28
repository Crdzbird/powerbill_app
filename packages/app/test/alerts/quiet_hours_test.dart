import 'package:app/models/alerts/quiet_hours.dart';
import 'package:app/models/alerts/quiet_hours_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

DateTime at(int hour, [int minute = 0]) => DateTime(2026, 11, 28, hour, minute);

void main() {
  group('a window inside one day', () {
    const hours = QuietHours(enabled: true, start: 13 * 60, end: 15 * 60);

    test('covers its start and not its end', () {
      expect(hours.covers(at(13)), isTrue);
      expect(hours.covers(at(14, 59)), isTrue);
      expect(hours.covers(at(15)), isFalse);
    });

    test('covers nothing outside it', () {
      expect(hours.covers(at(12, 59)), isFalse);
      expect(hours.covers(at(23)), isFalse);
      expect(hours.covers(at(0)), isFalse);
    });
  });

  group('a window past midnight, the default one', () {
    const hours = QuietHours(enabled: true);

    test('covers the evening, midnight and the early morning', () {
      expect(hours.covers(at(22)), isTrue);
      expect(hours.covers(at(23, 59)), isTrue);
      expect(hours.covers(at(0)), isTrue);
      expect(hours.covers(at(7, 59)), isTrue);
    });

    test('ends at its end and covers the day', () {
      expect(hours.covers(at(8)), isFalse);
      expect(hours.covers(at(12)), isFalse);
      expect(hours.covers(at(21, 59)), isFalse);
    });
  });

  test('switched off, covers nothing', () {
    const hours = QuietHours(start: 0, end: 23 * 60);
    expect(hours.covers(at(12)), isFalse);
  });

  test('an empty window covers nothing', () {
    const hours = QuietHours(enabled: true, start: 600, end: 600);
    expect(hours.covers(at(10)), isFalse);
  });

  test('starts off, from ten at night to eight in the morning', () {
    expect(MemoryPreferences().quietHours, const QuietHours());
    expect(const QuietHours().start, 22 * 60);
    expect(const QuietHours().end, 8 * 60);
    expect(const QuietHours().enabled, isFalse);
  });

  test('is stored under the names the iOS extension reads', () async {
    final preferences = MemoryPreferences();
    const hours = QuietHours(enabled: true, start: 23 * 60, end: 7 * 60);

    await preferences.setQuietHours(hours);

    expect(preferences.read<bool>('quiet_hours_enabled'), isTrue);
    expect(preferences.read<int>('quiet_hours_start'), 23 * 60);
    expect(preferences.read<int>('quiet_hours_end'), 7 * 60);
    expect(preferences.quietHours, hours);
  });

  test('keeps a moved end inside the day', () {
    expect(const QuietHours().copyWith(end: 24 * 60 + 30).end, 30);
  });
}
