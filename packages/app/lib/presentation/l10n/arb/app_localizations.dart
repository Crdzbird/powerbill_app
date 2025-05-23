import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ca'),
    Locale('ca', 'ES'),
    Locale.fromSubtags(
      languageCode: 'ca',
      countryCode: 'ES',
      scriptCode: 'valencia',
    ),
    Locale('de'),
    Locale('de', 'DE'),
    Locale('en', 'EN'),
    Locale('en', 'GB'),
    Locale('es'),
    Locale('es', 'ES'),
    Locale('es', 'NI'),
    Locale('eu'),
    Locale('eu', 'ES'),
    Locale('pl'),
    Locale('pl', 'PL'),
    Locale('ru'),
    Locale('ru', 'RU'),
    Locale('uk'),
    Locale('uk', 'UA'),
  ];

  /// No description provided for @powerbill.
  ///
  /// In en_EN, this message translates to:
  /// **'PowerBill'**
  String get powerbill;

  /// Current day
  ///
  /// In en_EN, this message translates to:
  /// **'{today}'**
  String today(DateTime today);

  /// Current day
  ///
  /// In en_EN, this message translates to:
  /// **'{today}'**
  String dayWithTime(DateTime today);

  /// Cost of the item including tax
  ///
  /// In en_EN, this message translates to:
  /// **'{cost} {currency} (incl. tax)'**
  String costWithTax(double cost, String currency);

  /// Cost of the item excluding tax
  ///
  /// In en_EN, this message translates to:
  /// **'{cost} {currency} (excl. tax)'**
  String costWithTaxExempt(double cost, String currency);

  /// Time range
  ///
  /// In en_EN, this message translates to:
  /// **'from {from} to {to}'**
  String from(DateTime from, DateTime to);

  /// Zero value with currency
  ///
  /// In en_EN, this message translates to:
  /// **'0.0000 {currency}'**
  String zero(String currency);

  /// No description provided for @settings.
  ///
  /// In en_EN, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en_EN, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicenses;

  /// App name and version
  ///
  /// In en_EN, this message translates to:
  /// **'PowerBill v{version}'**
  String appNameAndVersion(String version);

  /// No description provided for @authors.
  ///
  /// In en_EN, this message translates to:
  /// **'© 2025 PowerBill. All rights reserved.'**
  String get authors;

  /// No description provided for @detailBrief.
  ///
  /// In en_EN, this message translates to:
  /// **'PowerBill is a powerful tool for managing and analyzing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.'**
  String get detailBrief;

  /// The language message
  ///
  /// In en_EN, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @ukrainian.
  ///
  /// In en_EN, this message translates to:
  /// **'Ukraine'**
  String get ukrainian;

  /// No description provided for @polish.
  ///
  /// In en_EN, this message translates to:
  /// **'Poland'**
  String get polish;

  /// No description provided for @unitedKingdom.
  ///
  /// In en_EN, this message translates to:
  /// **'United Kingdom'**
  String get unitedKingdom;

  /// No description provided for @valencian.
  ///
  /// In en_EN, this message translates to:
  /// **'Valencian'**
  String get valencian;

  /// No description provided for @catalan.
  ///
  /// In en_EN, this message translates to:
  /// **'Catalan'**
  String get catalan;

  /// No description provided for @asturian.
  ///
  /// In en_EN, this message translates to:
  /// **'Asturian'**
  String get asturian;

  /// No description provided for @basque.
  ///
  /// In en_EN, this message translates to:
  /// **'Basque'**
  String get basque;

  /// No description provided for @galician.
  ///
  /// In en_EN, this message translates to:
  /// **'Galician'**
  String get galician;

  /// No description provided for @usa.
  ///
  /// In en_EN, this message translates to:
  /// **'USA'**
  String get usa;

  /// No description provided for @italy.
  ///
  /// In en_EN, this message translates to:
  /// **'Italy'**
  String get italy;

  /// No description provided for @spain.
  ///
  /// In en_EN, this message translates to:
  /// **'Spain'**
  String get spain;

  /// No description provided for @germany.
  ///
  /// In en_EN, this message translates to:
  /// **'Germany'**
  String get germany;

  /// No description provided for @france.
  ///
  /// In en_EN, this message translates to:
  /// **'France'**
  String get france;

  /// No description provided for @portugal.
  ///
  /// In en_EN, this message translates to:
  /// **'Portugal'**
  String get portugal;

  /// No description provided for @russia.
  ///
  /// In en_EN, this message translates to:
  /// **'Russia'**
  String get russia;

  /// No description provided for @japan.
  ///
  /// In en_EN, this message translates to:
  /// **'Japan'**
  String get japan;

  /// No description provided for @china.
  ///
  /// In en_EN, this message translates to:
  /// **'China'**
  String get china;

  /// No description provided for @korea.
  ///
  /// In en_EN, this message translates to:
  /// **'Korea'**
  String get korea;

  /// No description provided for @india.
  ///
  /// In en_EN, this message translates to:
  /// **'India'**
  String get india;

  /// No description provided for @brazil.
  ///
  /// In en_EN, this message translates to:
  /// **'Brazil'**
  String get brazil;

  /// No description provided for @mexico.
  ///
  /// In en_EN, this message translates to:
  /// **'Mexico'**
  String get mexico;

  /// No description provided for @argentina.
  ///
  /// In en_EN, this message translates to:
  /// **'Argentina'**
  String get argentina;

  /// No description provided for @chile.
  ///
  /// In en_EN, this message translates to:
  /// **'Chile'**
  String get chile;

  /// No description provided for @colombia.
  ///
  /// In en_EN, this message translates to:
  /// **'Colombia'**
  String get colombia;

  /// No description provided for @peru.
  ///
  /// In en_EN, this message translates to:
  /// **'Peru'**
  String get peru;

  /// No description provided for @venezuela.
  ///
  /// In en_EN, this message translates to:
  /// **'Venezuela'**
  String get venezuela;

  /// No description provided for @ecuador.
  ///
  /// In en_EN, this message translates to:
  /// **'Ecuador'**
  String get ecuador;

  /// No description provided for @bolivia.
  ///
  /// In en_EN, this message translates to:
  /// **'Bolivia'**
  String get bolivia;

  /// No description provided for @paraguay.
  ///
  /// In en_EN, this message translates to:
  /// **'Paraguay'**
  String get paraguay;

  /// No description provided for @uruguay.
  ///
  /// In en_EN, this message translates to:
  /// **'Uruguay'**
  String get uruguay;

  /// No description provided for @costaRica.
  ///
  /// In en_EN, this message translates to:
  /// **'Costa Rica'**
  String get costaRica;

  /// No description provided for @panama.
  ///
  /// In en_EN, this message translates to:
  /// **'Panama'**
  String get panama;

  /// No description provided for @nicaragua.
  ///
  /// In en_EN, this message translates to:
  /// **'Nicaragua'**
  String get nicaragua;

  /// No description provided for @honduras.
  ///
  /// In en_EN, this message translates to:
  /// **'Honduras'**
  String get honduras;

  /// No description provided for @elSalvador.
  ///
  /// In en_EN, this message translates to:
  /// **'El Salvador'**
  String get elSalvador;

  /// No description provided for @guatemala.
  ///
  /// In en_EN, this message translates to:
  /// **'Guatemala'**
  String get guatemala;

  /// No description provided for @belize.
  ///
  /// In en_EN, this message translates to:
  /// **'Belize'**
  String get belize;

  /// No description provided for @cuba.
  ///
  /// In en_EN, this message translates to:
  /// **'Cuba'**
  String get cuba;

  /// No description provided for @dominicanRepublic.
  ///
  /// In en_EN, this message translates to:
  /// **'Dom. Rep.'**
  String get dominicanRepublic;

  /// No description provided for @puertoRico.
  ///
  /// In en_EN, this message translates to:
  /// **'P. Rico'**
  String get puertoRico;

  /// No description provided for @haiti.
  ///
  /// In en_EN, this message translates to:
  /// **'Haiti'**
  String get haiti;

  /// No description provided for @jamaica.
  ///
  /// In en_EN, this message translates to:
  /// **'Jamaica'**
  String get jamaica;

  /// No description provided for @bahamas.
  ///
  /// In en_EN, this message translates to:
  /// **'Bahamas'**
  String get bahamas;

  /// No description provided for @barbados.
  ///
  /// In en_EN, this message translates to:
  /// **'Barbados'**
  String get barbados;

  /// No description provided for @trinidadAndTobago.
  ///
  /// In en_EN, this message translates to:
  /// **'Tr & Tob'**
  String get trinidadAndTobago;

  /// No description provided for @guyana.
  ///
  /// In en_EN, this message translates to:
  /// **'Guyana'**
  String get guyana;

  /// No description provided for @suriname.
  ///
  /// In en_EN, this message translates to:
  /// **'Suriname'**
  String get suriname;

  /// No description provided for @sweden.
  ///
  /// In en_EN, this message translates to:
  /// **'Sweden'**
  String get sweden;

  /// No description provided for @norway.
  ///
  /// In en_EN, this message translates to:
  /// **'Norway'**
  String get norway;

  /// No description provided for @denmark.
  ///
  /// In en_EN, this message translates to:
  /// **'Denmark'**
  String get denmark;

  /// No description provided for @finland.
  ///
  /// In en_EN, this message translates to:
  /// **'Finland'**
  String get finland;

  /// No description provided for @iceland.
  ///
  /// In en_EN, this message translates to:
  /// **'Iceland'**
  String get iceland;

  /// No description provided for @turkey.
  ///
  /// In en_EN, this message translates to:
  /// **'Turkey'**
  String get turkey;

  /// No description provided for @belgium.
  ///
  /// In en_EN, this message translates to:
  /// **'Belgium'**
  String get belgium;

  /// No description provided for @switzerland.
  ///
  /// In en_EN, this message translates to:
  /// **'Switzerland'**
  String get switzerland;

  /// No description provided for @poland.
  ///
  /// In en_EN, this message translates to:
  /// **'Poland'**
  String get poland;

  /// No description provided for @canada.
  ///
  /// In en_EN, this message translates to:
  /// **'Canada'**
  String get canada;

  /// No description provided for @thailand.
  ///
  /// In en_EN, this message translates to:
  /// **'Thailand'**
  String get thailand;

  /// No description provided for @vietnam.
  ///
  /// In en_EN, this message translates to:
  /// **'Vietnam'**
  String get vietnam;

  /// No description provided for @southKorea.
  ///
  /// In en_EN, this message translates to:
  /// **'South Korea'**
  String get southKorea;

  /// No description provided for @taiwan.
  ///
  /// In en_EN, this message translates to:
  /// **'Taiwan'**
  String get taiwan;

  /// No description provided for @indonesia.
  ///
  /// In en_EN, this message translates to:
  /// **'Indonesia'**
  String get indonesia;

  /// No description provided for @netherlands.
  ///
  /// In en_EN, this message translates to:
  /// **'Netherlands'**
  String get netherlands;

  /// No description provided for @changeLanguage.
  ///
  /// In en_EN, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @selectLanguage.
  ///
  /// In en_EN, this message translates to:
  /// **'Select language'**
  String get selectLanguage;

  /// No description provided for @theme.
  ///
  /// In en_EN, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @changeTheme.
  ///
  /// In en_EN, this message translates to:
  /// **'Change theme'**
  String get changeTheme;

  /// No description provided for @selectTheme.
  ///
  /// In en_EN, this message translates to:
  /// **'Select theme'**
  String get selectTheme;

  /// No description provided for @font.
  ///
  /// In en_EN, this message translates to:
  /// **'Font'**
  String get font;

  /// No description provided for @changeFont.
  ///
  /// In en_EN, this message translates to:
  /// **'Change font'**
  String get changeFont;

  /// No description provided for @selectFont.
  ///
  /// In en_EN, this message translates to:
  /// **'Select font'**
  String get selectFont;

  /// No description provided for @colorBlindness.
  ///
  /// In en_EN, this message translates to:
  /// **'Color blindness mode'**
  String get colorBlindness;

  /// No description provided for @selectColorBlindness.
  ///
  /// In en_EN, this message translates to:
  /// **'Select color blindness mode'**
  String get selectColorBlindness;

  /// No description provided for @changeColorBlindness.
  ///
  /// In en_EN, this message translates to:
  /// **'Change color blindness mode'**
  String get changeColorBlindness;

  /// No description provided for @color.
  ///
  /// In en_EN, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @changeColor.
  ///
  /// In en_EN, this message translates to:
  /// **'Change color'**
  String get changeColor;

  /// No description provided for @selectColor.
  ///
  /// In en_EN, this message translates to:
  /// **'Select color'**
  String get selectColor;

  /// No description provided for @none.
  ///
  /// In en_EN, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @protanopia.
  ///
  /// In en_EN, this message translates to:
  /// **'Protanopia'**
  String get protanopia;

  /// No description provided for @deuteranopia.
  ///
  /// In en_EN, this message translates to:
  /// **'Deuteranopia'**
  String get deuteranopia;

  /// No description provided for @tritanopia.
  ///
  /// In en_EN, this message translates to:
  /// **'Tritanopia'**
  String get tritanopia;

  /// No description provided for @achromatopsia.
  ///
  /// In en_EN, this message translates to:
  /// **'Achromatopsia'**
  String get achromatopsia;

  /// No description provided for @achromatomaly.
  ///
  /// In en_EN, this message translates to:
  /// **'Achromatomaly'**
  String get achromatomaly;

  /// No description provided for @tritanomaly.
  ///
  /// In en_EN, this message translates to:
  /// **'Tritanomaly'**
  String get tritanomaly;

  /// No description provided for @deuteranomaly.
  ///
  /// In en_EN, this message translates to:
  /// **'Deuteranomaly'**
  String get deuteranomaly;

  /// No description provided for @protanomaly.
  ///
  /// In en_EN, this message translates to:
  /// **'Protanomaly'**
  String get protanomaly;

  /// No description provided for @kansas.
  ///
  /// In en_EN, this message translates to:
  /// **'Kansas'**
  String get kansas;

  /// No description provided for @polar.
  ///
  /// In en_EN, this message translates to:
  /// **'Polar'**
  String get polar;

  /// No description provided for @segoeUI.
  ///
  /// In en_EN, this message translates to:
  /// **'Segoe UI'**
  String get segoeUI;

  /// No description provided for @roboto.
  ///
  /// In en_EN, this message translates to:
  /// **'Roboto'**
  String get roboto;

  /// No description provided for @dynamicNotification.
  ///
  /// In en_EN, this message translates to:
  /// **'Dynamic notifications'**
  String get dynamicNotification;

  /// No description provided for @descriptionDynamicNotification.
  ///
  /// In en_EN, this message translates to:
  /// **'Enable dynamic notifications to receive real-time updates about what time the cost it\'s higger/lower. Stay informed and make smarter decisions about your energy usage.'**
  String get descriptionDynamicNotification;

  /// No description provided for @peakTime.
  ///
  /// In en_EN, this message translates to:
  /// **'Peak time'**
  String get peakTime;

  /// No description provided for @detailPeakTime.
  ///
  /// In en_EN, this message translates to:
  /// **'Cost is higher than the average cost.'**
  String get detailPeakTime;

  /// No description provided for @gdpr.
  ///
  /// In en_EN, this message translates to:
  /// **'GDPR'**
  String get gdpr;

  /// No description provided for @dataCollection.
  ///
  /// In en_EN, this message translates to:
  /// **'Data Collection and Usage'**
  String get dataCollection;

  /// No description provided for @accept.
  ///
  /// In en_EN, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In en_EN, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @update.
  ///
  /// In en_EN, this message translates to:
  /// **'Update'**
  String get update;

  /// Time in chart
  ///
  /// In en_EN, this message translates to:
  /// **'{time}'**
  String chartTime(DateTime time);

  /// No description provided for @energyConsumptionForecast.
  ///
  /// In en_EN, this message translates to:
  /// **'Energy consumption forecast'**
  String get energyConsumptionForecast;

  /// No description provided for @chronologicalPrice.
  ///
  /// In en_EN, this message translates to:
  /// **'Chronological price'**
  String get chronologicalPrice;

  /// Decimal value
  ///
  /// In en_EN, this message translates to:
  /// **'{cost}'**
  String cost(double cost);

  /// No description provided for @light.
  ///
  /// In en_EN, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en_EN, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en_EN, this message translates to:
  /// **'System'**
  String get system;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ca',
    'de',
    'en',
    'es',
    'eu',
    'pl',
    'ru',
    'uk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script+country codes are specified.
  switch (locale.toString()) {
    case 'ca_ES_valencia':
      return AppLocalizationsCaEsValencia();
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'ca':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsCaEs();
        }
        break;
      }
    case 'de':
      {
        switch (locale.countryCode) {
          case 'DE':
            return AppLocalizationsDeDe();
        }
        break;
      }
    case 'en':
      {
        switch (locale.countryCode) {
          case 'EN':
            return AppLocalizationsEnEn();
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsEsEs();
          case 'NI':
            return AppLocalizationsEsNi();
        }
        break;
      }
    case 'eu':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsEuEs();
        }
        break;
      }
    case 'pl':
      {
        switch (locale.countryCode) {
          case 'PL':
            return AppLocalizationsPlPl();
        }
        break;
      }
    case 'ru':
      {
        switch (locale.countryCode) {
          case 'RU':
            return AppLocalizationsRuRu();
        }
        break;
      }
    case 'uk':
      {
        switch (locale.countryCode) {
          case 'UA':
            return AppLocalizationsUkUa();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'eu':
      return AppLocalizationsEu();
    case 'pl':
      return AppLocalizationsPl();
    case 'ru':
      return AppLocalizationsRu();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
