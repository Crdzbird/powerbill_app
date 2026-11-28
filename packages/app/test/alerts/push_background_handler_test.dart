import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'push_harness.dart';

void main() {
  late PushHarness push;

  setUp(() => push = PushHarness());

  const quiet = {
    'quiet_hours_enabled': true,
    'quiet_hours_start': 22 * 60,
    'quiet_hours_end': 8 * 60,
  };

  test("posts on the kind's own channel outside quiet hours", () async {
    await push.deliver({'kind': 'price_spike', 'title': 'T', 'body': 'B'});
    expect(push.channel(), 'alerts_price_spike');
  });

  test('posts on the quiet channel inside quiet hours', () async {
    await push.deliver(
      {'kind': 'cheapest_hour', 'title': 'T', 'body': 'B'},
      stored: quiet,
      now: DateTime(2026, 11, 28, 23, 30),
    );
    expect(push.channel(), 'alerts_quiet');
  });

  test('quiet hours that are switched off change nothing', () async {
    await push.deliver(
      {'kind': 'tomorrow_cheapest', 'title': 'T', 'body': 'B'},
      stored: {...quiet, 'quiet_hours_enabled': false},
      now: DateTime(2026, 11, 28, 23, 30),
    );
    expect(push.channel(), 'alerts_tomorrow_cheapest');
  });

  test("a missing title falls back to the kind's own name", () async {
    await push.deliver({'kind': 'cheapest_window'});
    expect(push.title(), 'Cheapest stretch');
  });

  test('shows nothing on iOS, where the system already did', () async {
    await push.deliver(
      {'kind': 'price_spike', 'title': 'T'},
      platform: TargetPlatform.iOS,
    );
    push.expectNothingShown();
  });

  test('ignores local kinds and anything that is not an alert', () async {
    await push.deliver({'kind': 'below_price', 'title': 'T'});
    await push.deliver({'kind': 'weekly', 'title': 'T'});
    await push.deliver({'title': 'T'});
    push.expectNothingShown();
  });
}
