import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// A stored row remembers which language its labels were written in.
void main() {
  final row = Powerbill(
    startsAt: DateTime.utc(2026, 11, 4, 11),
    endsAt: DateTime.utc(2026, 11, 4, 12),
    amount: '0.22717',
    localDate: '2026-11-04',
    localStartTime: '12:00',
    localEndTime: '13:00',
    hourLabel: '12-13h',
    periodLabel: '12-13 Uhr',
  );

  tearDown(() => ApiLanguage.tag = null);

  test('stamps a stored row with the language it was requested in', () {
    final entity = PowerbillTransformer(language: () => 'de-DE').toEntity(row);

    expect(entity.periodLabel, '12-13 Uhr');
    expect(entity.labelLanguage, 'de-DE');
    expect(entity.rangeFor('de-DE'), '12-13 Uhr');
    expect(entity.rangeFor('fr-FR'), '12-13h');
  });

  test('reads the language the client sends by default', () {
    ApiLanguage.tag = 'nl-NL';

    expect(PowerbillTransformer().toEntity(row).labelLanguage, 'nl-NL');
  });

  test('a row fetched before any language resolved claims none', () {
    final entity = PowerbillTransformer().toEntity(row);

    expect(entity.labelLanguage, '');
    expect(
      entity.rangeFor('de-DE'),
      '12-13h',
      reason: 'the server answered in Spanish, whatever the screen shows',
    );
  });

  test('the range survives the way back out of the cache', () {
    final transformer = PowerbillTransformer(language: () => 'de-DE');
    final back = transformer.toDomain(transformer.toEntity(row));

    expect(back.periodLabel, '12-13 Uhr');
  });
}
