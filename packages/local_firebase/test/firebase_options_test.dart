import 'package:flutter_test/flutter_test.dart';
import 'package:local_firebase/local_firebase.dart';

void main() {
  test('refuses options that were never supplied', () {
    // The test binary carries no --dart-define, so every field is empty —
    // exactly the state a `flutter run` with no defines produces.
    expect(
      () => DefaultFirebaseOptions.currentPlatform,
      throwsA(
        isA<StateError>()
            .having(
              (error) => error.message,
              'names what is missing',
              allOf(
                contains('apiKeyFirebase'),
                contains('appId'),
                contains('projectId'),
              ),
            )
            .having(
              (error) => error.message,
              'and says what it is not',
              contains('not a duplicate-app problem'),
            ),
      ),
    );
  });
}
