@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The day's date and the cost axis follow the language on screen.
///
/// Both used to be pinned to one pattern for every language: the date to
/// `d/MM/yyyy`, which an American reads as the eleventh of April, and the
/// euro to `€0.40`, which no Spanish price list writes. The date names the
/// weekday, since which day it is matters more here than which year.
void main() {
  setUpAll(initializeDateFormatting);

  final day = DateTime(2026, 11, 4);

  Future<AppLocalizations> load(Locale locale) =>
      AppLocalizations.delegate.load(locale);

  test('the date is written in each language order', () async {
    expect((await load(const Locale('en', 'EN'))).today(day), 'Wed, Nov 4');
    expect((await load(const Locale('es', 'ES'))).today(day), 'mié, 4 nov');
    expect((await load(const Locale('de', 'DE'))).today(day), 'Mi., 4. Nov.');
    expect((await load(const Locale('zh', 'CN'))).today(day), '11月4日周三');
  });

  test('the euro sits where each language puts it', () async {
    expect((await load(const Locale('en', 'EN'))).cost(0.4), '€0.40');
    expect((await load(const Locale('es', 'ES'))).cost(0.4), '0,40 €');
  });
}
