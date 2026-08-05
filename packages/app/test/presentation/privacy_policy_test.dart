@TestOn('vm')
library;

import 'package:app/presentation/legal/privacy_policy_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  ApiEnvelope<Map<String, dynamic>> envelope(Map<String, dynamic> data) =>
      ApiEnvelope<Map<String, dynamic>>(data: data, meta: const ResponseMeta());

  /// A fetch that always answers the same way.
  PrivacyPolicyFetch always(
    (ApiError?, ApiEnvelope<Map<String, dynamic>>?) response,
  ) => ({language}) async => response;

  test('a policy with sections loads', () async {
    final cubit = PrivacyPolicyCubit(
      always((
        null,
        envelope({
          'sections': const [
            {
              'number': '1',
              'title': 'What we collect',
              'paragraphs': ['A'],
            },
          ],
        }),
      )),
    );

    await cubit.load('en');

    expect(cubit.state, isA<PrivacyPolicyLoaded>());
    final document = (cubit.state as PrivacyPolicyLoaded).document;
    expect(document.sections.single.title, 'What we collect');
  });

  test('a transport failure is a failure', () async {
    final cubit = PrivacyPolicyCubit(
      always((const ApiError.malformed('nope'), null)),
    );

    await cubit.load('en');

    expect(cubit.state, isA<PrivacyPolicyFailure>());
  });

  test('an empty policy is a failure, not a blank page', () async {
    // A 200 carrying nothing renders as an empty screen, which reads as the
    // app hiding something rather than as the network being down.
    final cubit = PrivacyPolicyCubit(always((null, envelope({}))));

    await cubit.load('en');

    expect(cubit.state, isA<PrivacyPolicyFailure>());
  });

  test('malformed sections are skipped, not fatal', () async {
    // The content comes off the network; a policy that renders slightly wrong
    // beats one that crashes the screen someone opened to read it.
    final document = LegalDocument.fromJson(const {
      'sections': [
        'not a section',
        {
          'title': 'Real',
          'paragraphs': ['ok', 42],
        },
        null,
      ],
    });

    expect(document.sections.single.title, 'Real');
    expect(document.sections.single.paragraphs, ['ok']);
  });

  test("the server's snake_case caption is read", () async {
    // The live endpoint sends last_updated_label; this client was reading
    // lastUpdatedLabel, its own invention, so the caption never rendered.
    final document = LegalDocument.fromJson(const {
      'title': 'Privacidad',
      'last_updated_label': 'Actualizado el 5 de agosto de 2026',
      'sections': [
        {'number': '1', 'title': 'Quien trata tus datos', 'paragraphs': ['x']},
      ],
    });

    expect(document.lastUpdatedLabel, 'Actualizado el 5 de agosto de 2026');
    expect(document.title, 'Privacidad');
    expect(document.sections.single.number, '1');
  });
}
