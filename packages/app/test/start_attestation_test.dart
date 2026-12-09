import 'dart:async';

import 'package:app/start_attestation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('attestation waits for the first frame and the settle', () async {
    final frame = Completer<void>();
    var attested = 0;

    final started = attestWhenSettled(
      firstFrame: frame.future,
      settle: const Duration(milliseconds: 20),
      attest: () async => attested++,
    );
    await pumpEventQueue();
    expect(attested, 0, reason: 'it used to start at launch');

    frame.complete();
    await pumpEventQueue();
    expect(attested, 0, reason: 'the first prices go first');

    await started;
    expect(attested, 1);
  });
}
