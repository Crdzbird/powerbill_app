import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

PowerbillEntity _bill({String periodLabel = '', String labelLanguage = ''}) =>
    PowerbillEntity(
      id: 1,
      sourceCode: 'ree_pvpc',
      startsAt: DateTime.utc(2026, 11, 4, 11),
      endsAt: DateTime.utc(2026, 11, 4, 12),
      amount: '0.22717',
      amountLabel: '',
      amountWithTax: '',
      amountWithTaxLabel: '',
      localDate: '2026-11-04',
      localStartTime: '12:00',
      localEndTime: '13:00',
      hourLabel: '12-13h',
      periodLabel: periodLabel,
      labelLanguage: labelLanguage,
      cheapest: false,
    );

/// The server writes the hour range in the language it was asked for, and the
/// row keeps that language until the next fetch replaces it.
void main() {
  test('shows the range written for the language on screen', () {
    final bill = _bill(periodLabel: '12-1 PM', labelLanguage: 'en-EN');
    expect(bill.rangeFor('en-EN'), '12-1 PM');
  });

  test('falls back to the publisher label for another language', () {
    final bill = _bill(periodLabel: '12-1 PM', labelLanguage: 'en-EN');
    expect(
      bill.rangeFor('es-ES'),
      '12-13h',
      reason: 'an English range on a Spanish screen until it is refetched',
    );
  });

  test('reads underscore and hyphen tags as the same language', () {
    final bill = _bill(periodLabel: '12-13 Uhr', labelLanguage: 'de_DE');
    expect(
      bill.rangeFor('de-DE'),
      '12-13 Uhr',
      reason: 'the widget refresh stores tags with underscores',
    );
  });

  test('falls back when the server sent no range', () {
    expect(_bill(labelLanguage: 'en-EN').rangeFor('en-EN'), '12-13h');
  });

  test('a row cached before the column existed shows the publisher label', () {
    expect(_bill().rangeFor('en-EN'), '12-13h');
  });
}
