import 'package:app/models/offered_languages.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_language/local_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

List<LocalizationEnum> offered(List<Locale> device) => offeredLanguages(
  device: device,
  shipped: AppLocalizations.supportedLocales,
);

void main() {
  final everything = offered(const []);

  test('with nothing from the device, every shipped language is offered', () {
    expect(everything, hasLength(20));
    expect(everything.toSet(), hasLength(everything.length));
    expect(everything, contains(LocalizationEnum.ukrainian));
  });

  test('a device language without a region still comes first', () {
    final list = offered(const [Locale('en')]);
    expect(list.first, LocalizationEnum.usa);
    expect(list, hasLength(everything.length));
  });

  test('a region the app does not ship falls back to the language', () {
    expect(offered(const [Locale('es', 'US')]).first, LocalizationEnum.spain);
  });

  test('a shipped region is matched exactly', () {
    expect(
      offered(const [Locale('en', 'GB')]).first,
      LocalizationEnum.unitedKingdom,
    );
    expect(
      offered(const [Locale('es', 'NI')]).first,
      LocalizationEnum.nicaragua,
    );
  });

  test('the device order is kept, and each language appears once', () {
    final list = offered(const [Locale('fr', 'FR'), Locale('de')]);
    expect(list.take(2), [LocalizationEnum.france, LocalizationEnum.germany]);
    expect(list, hasLength(everything.length));
  });

  test('a language the app is not translated into is skipped', () {
    final list = offered(const [Locale('ja', 'JP'), Locale('it')]);
    expect(list.first, LocalizationEnum.italy);
    expect(list, isNot(contains(LocalizationEnum.japan)));
  });
}
