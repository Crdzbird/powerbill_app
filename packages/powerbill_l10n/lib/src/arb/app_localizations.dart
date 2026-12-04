import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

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
    Locale('ar'),
    Locale('ar', 'SA'),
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
    Locale('fr'),
    Locale('fr', 'FR'),
    Locale('gl'),
    Locale('gl', 'ES'),
    Locale('it'),
    Locale('it', 'IT'),
    Locale('nl'),
    Locale('nl', 'NL'),
    Locale('pl'),
    Locale('pl', 'PL'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ro', 'RO'),
    Locale('ru'),
    Locale('ru', 'RU'),
    Locale('sv'),
    Locale('sv', 'SE'),
    Locale('uk'),
    Locale('uk', 'UA'),
    Locale('zh'),
    Locale('zh', 'CN'),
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
  String costWithTax(String cost, String currency);

  /// Cost of the item excluding tax
  ///
  /// In en_EN, this message translates to:
  /// **'{cost} {currency} (excl. tax)'**
  String costWithTaxExempt(String cost, String currency);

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
  /// **'Color vision'**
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

  /// No description provided for @notificationsUnavailable.
  ///
  /// In en_EN, this message translates to:
  /// **'Notification settings could not be reached. They will be retried the next time you open this screen.'**
  String get notificationsUnavailable;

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

  /// No description provided for @dayPrices.
  ///
  /// In en_EN, this message translates to:
  /// **'The day\'s prices'**
  String get dayPrices;

  /// No description provided for @chronologicalPrice.
  ///
  /// In en_EN, this message translates to:
  /// **'Chronological price'**
  String get chronologicalPrice;

  /// No description provided for @history.
  ///
  /// In en_EN, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @historySubtitle.
  ///
  /// In en_EN, this message translates to:
  /// **'Browse past days. Tap one to see the full breakdown.'**
  String get historySubtitle;

  /// No description provided for @monthAverage.
  ///
  /// In en_EN, this message translates to:
  /// **'Month average'**
  String get monthAverage;

  /// No description provided for @cheapestDay.
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest day'**
  String get cheapestDay;

  /// No description provided for @dearestDay.
  ///
  /// In en_EN, this message translates to:
  /// **'Priciest day'**
  String get dearestDay;

  /// No description provided for @noHistoryForMonth.
  ///
  /// In en_EN, this message translates to:
  /// **'No prices published for this month.'**
  String get noHistoryForMonth;

  /// No description provided for @previousMonth.
  ///
  /// In en_EN, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en_EN, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @todayBadge.
  ///
  /// In en_EN, this message translates to:
  /// **'Today'**
  String get todayBadge;

  /// No description provided for @cheaperLegend.
  ///
  /// In en_EN, this message translates to:
  /// **'Cheaper'**
  String get cheaperLegend;

  /// No description provided for @dearerLegend.
  ///
  /// In en_EN, this message translates to:
  /// **'Pricier'**
  String get dearerLegend;

  /// No description provided for @bestHours.
  ///
  /// In en_EN, this message translates to:
  /// **'Best hours'**
  String get bestHours;

  /// No description provided for @bestHoursSubtitle.
  ///
  /// In en_EN, this message translates to:
  /// **'The cheapest time to run it'**
  String get bestHoursSubtitle;

  /// No description provided for @compareSources.
  ///
  /// In en_EN, this message translates to:
  /// **'Compare'**
  String get compareSources;

  /// No description provided for @compareSourcesSubtitle.
  ///
  /// In en_EN, this message translates to:
  /// **'Regulated tariff vs wholesale market'**
  String get compareSourcesSubtitle;

  /// No description provided for @washingMachine.
  ///
  /// In en_EN, this message translates to:
  /// **'Washing machine'**
  String get washingMachine;

  /// No description provided for @dishwasher.
  ///
  /// In en_EN, this message translates to:
  /// **'Dishwasher'**
  String get dishwasher;

  /// No description provided for @tumbleDryer.
  ///
  /// In en_EN, this message translates to:
  /// **'Tumble dryer'**
  String get tumbleDryer;

  /// No description provided for @waterHeater.
  ///
  /// In en_EN, this message translates to:
  /// **'Water heater'**
  String get waterHeater;

  /// No description provided for @electricCar.
  ///
  /// In en_EN, this message translates to:
  /// **'Electric car'**
  String get electricCar;

  /// Recommended window start
  ///
  /// In en_EN, this message translates to:
  /// **'Start at {start}'**
  String recommendedSlot(String start);

  /// Window range
  ///
  /// In en_EN, this message translates to:
  /// **'{start} to {end}'**
  String slotRange(String start, String end);

  /// Window length in hours
  ///
  /// In en_EN, this message translates to:
  /// **'{hours}h'**
  String durationHours(String hours);

  /// Estimated run cost
  ///
  /// In en_EN, this message translates to:
  /// **'About €{cost}'**
  String estimatedCost(String cost);

  /// Power assumption behind the estimate
  ///
  /// In en_EN, this message translates to:
  /// **'Estimate, assuming about {watts} W'**
  String assumesPower(String watts);

  /// Saving against the worst window
  ///
  /// In en_EN, this message translates to:
  /// **'Saves about €{amount} against the priciest slot'**
  String savingVersusWorst(String amount);

  /// No description provided for @otherGoodSlots.
  ///
  /// In en_EN, this message translates to:
  /// **'Other good times'**
  String get otherGoodSlots;

  /// No description provided for @tomorrowBadge.
  ///
  /// In en_EN, this message translates to:
  /// **'Tomorrow'**
  String get tomorrowBadge;

  /// No description provided for @paidToUse.
  ///
  /// In en_EN, this message translates to:
  /// **'Price goes negative in this window'**
  String get paidToUse;

  /// No description provided for @noWindowAvailable.
  ///
  /// In en_EN, this message translates to:
  /// **'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow\'s prices arrive.'**
  String get noWindowAvailable;

  /// No description provided for @noPricesYet.
  ///
  /// In en_EN, this message translates to:
  /// **'No prices cached yet. Reconnect and refresh.'**
  String get noPricesYet;

  /// No description provided for @averagePriceLabel.
  ///
  /// In en_EN, this message translates to:
  /// **'Average'**
  String get averagePriceLabel;

  /// No description provided for @cheapestLabel.
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest'**
  String get cheapestLabel;

  /// No description provided for @dearestLabel.
  ///
  /// In en_EN, this message translates to:
  /// **'Priciest'**
  String get dearestLabel;

  /// How many intervals a source published
  ///
  /// In en_EN, this message translates to:
  /// **'{count} intervals'**
  String intervalsPublished(int count);

  /// No description provided for @regulatedTariff.
  ///
  /// In en_EN, this message translates to:
  /// **'Regulated'**
  String get regulatedTariff;

  /// No description provided for @wholesaleMarket.
  ///
  /// In en_EN, this message translates to:
  /// **'Wholesale'**
  String get wholesaleMarket;

  /// No description provided for @defaultSourceBadge.
  ///
  /// In en_EN, this message translates to:
  /// **'Default'**
  String get defaultSourceBadge;

  /// No description provided for @noDataPublished.
  ///
  /// In en_EN, this message translates to:
  /// **'Nothing published for this day'**
  String get noDataPublished;

  /// No description provided for @compareExplainer.
  ///
  /// In en_EN, this message translates to:
  /// **'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid. It moves further, and can go below zero when solar output is high.'**
  String get compareExplainer;

  /// No description provided for @retry.
  ///
  /// In en_EN, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @badRequest.
  ///
  /// In en_EN, this message translates to:
  /// **'That request was not valid.'**
  String get badRequest;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en_EN, this message translates to:
  /// **'Could not reach the price service.'**
  String get somethingWentWrong;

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

  /// No description provided for @liquidGlass.
  ///
  /// In en_EN, this message translates to:
  /// **'Liquid Glass'**
  String get liquidGlass;

  /// No description provided for @descriptionLiquidGlass.
  ///
  /// In en_EN, this message translates to:
  /// **'Frosts the bars so what is behind them shows through. Falls back to solid with Reduce Transparency or Increase Contrast.'**
  String get descriptionLiquidGlass;

  /// No description provided for @bandCheap.
  ///
  /// In en_EN, this message translates to:
  /// **'Low'**
  String get bandCheap;

  /// No description provided for @bandAverage.
  ///
  /// In en_EN, this message translates to:
  /// **'Average'**
  String get bandAverage;

  /// No description provided for @bandAbove.
  ///
  /// In en_EN, this message translates to:
  /// **'High'**
  String get bandAbove;

  /// No description provided for @bandTop.
  ///
  /// In en_EN, this message translates to:
  /// **'Peak'**
  String get bandTop;

  /// No description provided for @widgetNoData.
  ///
  /// In en_EN, this message translates to:
  /// **'No prices yet'**
  String get widgetNoData;

  /// No description provided for @sectionAppearance.
  ///
  /// In en_EN, this message translates to:
  /// **'Appearance'**
  String get sectionAppearance;

  /// No description provided for @sectionNotifications.
  ///
  /// In en_EN, this message translates to:
  /// **'Notifications'**
  String get sectionNotifications;

  /// No description provided for @sectionPrivacy.
  ///
  /// In en_EN, this message translates to:
  /// **'Privacy'**
  String get sectionPrivacy;

  /// No description provided for @sectionAbout.
  ///
  /// In en_EN, this message translates to:
  /// **'About'**
  String get sectionAbout;

  /// No description provided for @nowLabel.
  ///
  /// In en_EN, this message translates to:
  /// **'Now'**
  String get nowLabel;

  /// No description provided for @privacyPolicy.
  ///
  /// In en_EN, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicyUnavailable.
  ///
  /// In en_EN, this message translates to:
  /// **'The privacy policy could not be loaded. Check your connection and try again.'**
  String get privacyPolicyUnavailable;

  /// No description provided for @analyticsTitle.
  ///
  /// In en_EN, this message translates to:
  /// **'Help improve PowerBill?'**
  String get analyticsTitle;

  /// No description provided for @analyticsNoAccounts.
  ///
  /// In en_EN, this message translates to:
  /// **'PowerBill has no accounts. We never collect your name, email address or location.'**
  String get analyticsNoAccounts;

  /// No description provided for @analyticsWhat.
  ///
  /// In en_EN, this message translates to:
  /// **'If you allow it, we count which screens get opened and how often, tied to a random identifier for this install, never to you.'**
  String get analyticsWhat;

  /// No description provided for @analyticsCrashes.
  ///
  /// In en_EN, this message translates to:
  /// **'If you allow it, a crash also sends a report with the app version, language and price series, so we can fix it.'**
  String get analyticsCrashes;

  /// No description provided for @analyticsWhy.
  ///
  /// In en_EN, this message translates to:
  /// **'It tells us which parts of the app are worth improving. Nothing you do here is shared or sold, and you can change your mind in Settings at any time.'**
  String get analyticsWhy;

  /// No description provided for @analyticsAllow.
  ///
  /// In en_EN, this message translates to:
  /// **'Allow'**
  String get analyticsAllow;

  /// No description provided for @analyticsDecline.
  ///
  /// In en_EN, this message translates to:
  /// **'No thanks'**
  String get analyticsDecline;

  /// No description provided for @termsOfService.
  ///
  /// In en_EN, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @addWidget.
  ///
  /// In en_EN, this message translates to:
  /// **'Home screen widget'**
  String get addWidget;

  /// No description provided for @addWidgetAction.
  ///
  /// In en_EN, this message translates to:
  /// **'Add'**
  String get addWidgetAction;

  /// No description provided for @addWidgetIosSteps.
  ///
  /// In en_EN, this message translates to:
  /// **'iOS does not let an app add its own widget. Touch and hold the home screen, tap Edit, then Add Widget, and choose PowerBill.'**
  String get addWidgetIosSteps;

  /// No description provided for @gotIt.
  ///
  /// In en_EN, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// Heading for the help-and-feedback group in Settings
  ///
  /// In en_EN, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// Opens the store review prompt
  ///
  /// In en_EN, this message translates to:
  /// **'Rate PowerBill'**
  String get rateApp;

  /// Opens an email to the developer
  ///
  /// In en_EN, this message translates to:
  /// **'Report a problem'**
  String get reportProblem;

  /// Subject line of the report email
  ///
  /// In en_EN, this message translates to:
  /// **'PowerBill: problem report'**
  String get reportEmailSubject;

  /// Body the report email is prefilled with, above the diagnostics
  ///
  /// In en_EN, this message translates to:
  /// **'Describe what happened, and what you expected instead.\n\n---\nThe lines below help identify the build. Please keep them.\n'**
  String get reportEmailBody;

  /// Shown when no mail client can be opened
  ///
  /// In en_EN, this message translates to:
  /// **'No email app is set up on this device.'**
  String get reportEmailUnavailable;

  /// Title of the feature tour screen
  ///
  /// In en_EN, this message translates to:
  /// **'What PowerBill does'**
  String get discoverTitle;

  /// Subtitle of the feature tour screen
  ///
  /// In en_EN, this message translates to:
  /// **'Everything the app can do, in one place.'**
  String get discoverSubtitle;

  /// Settings row that opens the feature tour
  ///
  /// In en_EN, this message translates to:
  /// **'Features'**
  String get discoverEntry;

  /// Feature tour: dashboard
  ///
  /// In en_EN, this message translates to:
  /// **'The price right now, and whether that is cheap, average or dear for today.'**
  String get discoverNowDetail;

  /// Feature tour: day trend
  ///
  /// In en_EN, this message translates to:
  /// **'Every hour of the day as a chart, with the full list underneath.'**
  String get discoverForecastDetail;

  /// Feature tour: best hours
  ///
  /// In en_EN, this message translates to:
  /// **'The cheapest window to run a washing machine, dishwasher or dryer, and what it saves.'**
  String get discoverBestHoursDetail;

  /// Feature tour: compare
  ///
  /// In en_EN, this message translates to:
  /// **'The regulated tariff against the wholesale market, side by side.'**
  String get discoverCompareDetail;

  /// Feature tour: history
  ///
  /// In en_EN, this message translates to:
  /// **'Past days and months, so you can see how today compares.'**
  String get discoverHistoryDetail;

  /// Feature tour: notifications
  ///
  /// In en_EN, this message translates to:
  /// **'Get told when the cheapest hour starts, when the best block for a long load begins, or before the price climbs sharply.'**
  String get discoverNotificationsDetail;

  /// Feature tour: home-screen widget
  ///
  /// In en_EN, this message translates to:
  /// **'Today\'s price on your home screen, without opening the app.'**
  String get discoverWidgetDetail;

  /// Feature tour: colour vision
  ///
  /// In en_EN, this message translates to:
  /// **'Recolours the price bands for eight kinds of colour vision, and never uses colour alone.'**
  String get discoverColorVisionDetail;

  /// Feature tour: liquid glass
  ///
  /// In en_EN, this message translates to:
  /// **'Frosted bars that let the prices show through, on iOS.'**
  String get discoverGlassDetail;

  /// Feature tour: haptic band cue
  ///
  /// In en_EN, this message translates to:
  /// **'Press and hold the price to feel today\'s band tapped out in Morse.'**
  String get discoverHapticsDetail;

  /// Accessibility hint on the dashboard price
  ///
  /// In en_EN, this message translates to:
  /// **'Hold to feel the band'**
  String get bandHapticHint;

  /// Shown when the device cannot vibrate a custom pattern
  ///
  /// In en_EN, this message translates to:
  /// **'{band} is {morse} in Morse'**
  String bandHapticMorse(String band, String morse);

  /// Single letter tapped out for a cheap hour. Use a letter that exists in Morse.
  ///
  /// In en_EN, this message translates to:
  /// **'C'**
  String get bandCheapLetter;

  /// Single letter tapped out for an average hour. Use a letter that exists in Morse.
  ///
  /// In en_EN, this message translates to:
  /// **'A'**
  String get bandAverageLetter;

  /// Single letter tapped out for an expensive hour. Use a letter that exists in Morse.
  ///
  /// In en_EN, this message translates to:
  /// **'H'**
  String get bandAboveLetter;

  /// Screen-reader label for the dashboard price
  ///
  /// In en_EN, this message translates to:
  /// **'Current price {price}, {band} for today'**
  String a11yPriceNow(String price, String band);

  /// Price band, spoken
  ///
  /// In en_EN, this message translates to:
  /// **'cheap'**
  String get a11yBandCheap;

  /// Price band, spoken
  ///
  /// In en_EN, this message translates to:
  /// **'average'**
  String get a11yBandAverage;

  /// Price band, spoken
  ///
  /// In en_EN, this message translates to:
  /// **'above average'**
  String get a11yBandAbove;

  /// Screen-reader label for the forecast chart
  ///
  /// In en_EN, this message translates to:
  /// **'Chart of today\'s prices by hour. Swipe through the list below for each hour.'**
  String get a11yChart;

  /// Screen-reader label for the refresh button
  ///
  /// In en_EN, this message translates to:
  /// **'Reload today\'s prices'**
  String get a11yRefresh;

  /// Name of the haptic band cue in the feature tour
  ///
  /// In en_EN, this message translates to:
  /// **'Feel the price'**
  String get bandHapticTitle;

  /// Single letter tapped out for the dearest hours. Use a letter that exists in Morse.
  ///
  /// In en_EN, this message translates to:
  /// **'T'**
  String get bandTopLetter;

  /// Price band, spoken
  ///
  /// In en_EN, this message translates to:
  /// **'the dearest of the day'**
  String get a11yBandTop;

  /// Country name for the Romanian locale
  ///
  /// In en_EN, this message translates to:
  /// **'Romania'**
  String get romania;

  /// Country name for the Arabic locale
  ///
  /// In en_EN, this message translates to:
  /// **'Saudi Arabia'**
  String get saudiArabia;

  /// A server-rendered price, which already carries its own currency symbol and unit, plus the tax qualifier.
  ///
  /// In en_EN, this message translates to:
  /// **'{price} (incl. tax)'**
  String costRenderedWithTax(String price);

  /// A server-rendered price, which already carries its own currency symbol and unit, plus the tax qualifier.
  ///
  /// In en_EN, this message translates to:
  /// **'{price} (excl. tax)'**
  String costRenderedNoTax(String price);

  /// The unit every price on the screen is in, stated once with the tax qualifier.
  ///
  /// In en_EN, this message translates to:
  /// **'{unit} (incl. tax)'**
  String unitWithTax(String unit);

  /// The unit a column of pre-tax prices is in, stated once in the list header.
  ///
  /// In en_EN, this message translates to:
  /// **'{unit} (excl. tax)'**
  String unitNoTax(String unit);

  /// The ends of the day's price scale, for a screen reader.
  ///
  /// In en_EN, this message translates to:
  /// **'Today runs from {low} to {high}'**
  String a11yDayRange(String low, String high);

  /// The caption above the price: that it is the price now, and the interval it belongs to.
  ///
  /// In en_EN, this message translates to:
  /// **'Now, {period}'**
  String nowWithPeriod(String period);

  /// Caption under a group of aggregate prices, saying they are pre-tax. The API renders only the pre-tax figure, so these carry no tax.
  ///
  /// In en_EN, this message translates to:
  /// **'Prices shown exclude tax.'**
  String get pricesExcludeTax;

  /// Title of the first-run haptic cue sheet
  ///
  /// In en_EN, this message translates to:
  /// **'Feel the price?'**
  String get hapticTitle;

  /// What the haptic cue does
  ///
  /// In en_EN, this message translates to:
  /// **'Hold the price on the dashboard and PowerBill taps out today\'s level in Morse, one short letter, under a second.'**
  String get hapticWhat;

  /// Why it helps
  ///
  /// In en_EN, this message translates to:
  /// **'The level is otherwise carried by a colour, a word and a bar, all of which want eyes. This is the same fact through touch, so you can check on the way out of the door.'**
  String get hapticWhy;

  /// Enables the haptic cue
  ///
  /// In en_EN, this message translates to:
  /// **'Turn it on'**
  String get hapticEnable;

  /// Leaves it off
  ///
  /// In en_EN, this message translates to:
  /// **'Not now'**
  String get hapticSkip;

  /// Settings row label for the haptic cue
  ///
  /// In en_EN, this message translates to:
  /// **'Haptic price cue'**
  String get hapticSetting;

  /// Notification title when the cheapest hour begins
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest hour'**
  String get alertCheapestHourTitle;

  /// Notification body when the cheapest hour begins
  ///
  /// In en_EN, this message translates to:
  /// **'The cheapest hour of the day starts now.'**
  String get alertCheapestHourBody;

  /// Notification title when the cheapest multi-hour block begins
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest stretch'**
  String get alertCheapestWindowTitle;

  /// Notification body when the cheapest multi-hour block begins
  ///
  /// In en_EN, this message translates to:
  /// **'The best block for a washing machine or dryer starts now.'**
  String get alertCheapestWindowBody;

  /// Notification title warning of a sharp price rise
  ///
  /// In en_EN, this message translates to:
  /// **'Price about to rise'**
  String get alertPriceSpikeTitle;

  /// Notification body warning of a sharp price rise
  ///
  /// In en_EN, this message translates to:
  /// **'The price climbs sharply in the next hour.'**
  String get alertPriceSpikeBody;

  /// Notification title, and switch label, for the price somebody chose to watch for
  ///
  /// In en_EN, this message translates to:
  /// **'Below your price'**
  String get alertBelowThresholdTitle;

  /// Notification body when the price reaches the chosen figure
  ///
  /// In en_EN, this message translates to:
  /// **'The price has dropped to the figure you set.'**
  String get alertBelowThresholdBody;

  /// Accessibility label for the button that lowers the chosen price
  ///
  /// In en_EN, this message translates to:
  /// **'Lower the price'**
  String get alertThresholdDecrease;

  /// Accessibility label for the button that raises the chosen price
  ///
  /// In en_EN, this message translates to:
  /// **'Raise the price'**
  String get alertThresholdIncrease;

  /// Label on the chip that opens the add-an-appliance sheet
  ///
  /// In en_EN, this message translates to:
  /// **'Add'**
  String get applianceAdd;

  /// Title of the sheet where an appliance is described
  ///
  /// In en_EN, this message translates to:
  /// **'Add an appliance'**
  String get applianceNewTitle;

  /// Label of the appliance name field
  ///
  /// In en_EN, this message translates to:
  /// **'Name'**
  String get applianceNameLabel;

  /// Label of the appliance power draw field
  ///
  /// In en_EN, this message translates to:
  /// **'Watts'**
  String get applianceWattsLabel;

  /// Helper text naming the power draws that are accepted
  ///
  /// In en_EN, this message translates to:
  /// **'{min} to {max} W'**
  String applianceWattsRange(String min, String max);

  /// Label of the control setting how long the appliance runs
  ///
  /// In en_EN, this message translates to:
  /// **'How long it runs'**
  String get applianceRunLabel;

  /// Button that stores the described appliance
  ///
  /// In en_EN, this message translates to:
  /// **'Save'**
  String get applianceSave;

  /// Names the cheapest stretch of the day in the Siri and Shortcuts answer
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest today'**
  String get widgetCheapestToday;

  /// Button that puts the cheapest window on the lock screen
  ///
  /// In en_EN, this message translates to:
  /// **'Track on lock screen'**
  String get countdownStart;

  /// Button that takes the lock screen countdown away
  ///
  /// In en_EN, this message translates to:
  /// **'Stop tracking'**
  String get countdownStop;

  /// Lock screen headline while the cheap window is still ahead
  ///
  /// In en_EN, this message translates to:
  /// **'Cheap hours coming'**
  String get countdownWaiting;

  /// Lock screen headline once the cheap window has opened
  ///
  /// In en_EN, this message translates to:
  /// **'Cheap hours now'**
  String get countdownRunning;

  /// Button recording that the recommended window was actually used
  ///
  /// In en_EN, this message translates to:
  /// **'I ran it'**
  String get ranIt;

  /// The same button once the run has been recorded
  ///
  /// In en_EN, this message translates to:
  /// **'Recorded'**
  String get ranItDone;

  /// Heading of the card totalling the current month's runs
  ///
  /// In en_EN, this message translates to:
  /// **'This month'**
  String get thisMonthTitle;

  /// How many runs were recorded this month
  ///
  /// In en_EN, this message translates to:
  /// **'{count, plural, one{{count} run recorded} other{{count} runs recorded}}'**
  String thisMonthRuns(int count);

  /// What this month's recorded runs cost in total
  ///
  /// In en_EN, this message translates to:
  /// **'They came to €{cost}'**
  String thisMonthCost(String cost);

  /// How much less they cost than the worst slots would have
  ///
  /// In en_EN, this message translates to:
  /// **'€{saved} less than the worst hours'**
  String thisMonthSaved(String saved);

  /// Explains what the saving is measured against
  ///
  /// In en_EN, this message translates to:
  /// **'Against the dearest slot of the same length, each day'**
  String get thisMonthBasis;

  /// Heading of the card comparing somebody's own contract with PVPC
  ///
  /// In en_EN, this message translates to:
  /// **'Your tariff'**
  String get yourTariffTitle;

  /// Shown when no contract has been entered yet
  ///
  /// In en_EN, this message translates to:
  /// **'Tell the app what you pay and it will compare it with PVPC.'**
  String get yourTariffInvite;

  /// Shown when too few days are cached to compare
  ///
  /// In en_EN, this message translates to:
  /// **'Not enough days cached yet to compare.'**
  String get yourTariffNotEnough;

  /// Button opening the sheet for somebody with no contract entered
  ///
  /// In en_EN, this message translates to:
  /// **'Add my tariff'**
  String get yourTariffAdd;

  /// Button opening the sheet for somebody who already entered one
  ///
  /// In en_EN, this message translates to:
  /// **'Edit'**
  String get yourTariffEdit;

  /// Verdict when the entered contract averages more than PVPC
  ///
  /// In en_EN, this message translates to:
  /// **'Yours costs {gap} €/kWh more'**
  String yourTariffDearer(String gap);

  /// Verdict when the entered contract averages less than PVPC
  ///
  /// In en_EN, this message translates to:
  /// **'Yours costs {gap} €/kWh less'**
  String yourTariffCheaper(String gap);

  /// Verdict when the two are within a tenth of a cent per kWh
  ///
  /// In en_EN, this message translates to:
  /// **'The two are level'**
  String get yourTariffLevel;

  /// The two averages being compared, per kWh before tax
  ///
  /// In en_EN, this message translates to:
  /// **'Yours {mine}, PVPC {market}, per kWh before tax'**
  String yourTariffAverages(String mine, String market);

  /// Says how many days were compared and what the comparison assumes
  ///
  /// In en_EN, this message translates to:
  /// **'Over {days} days, assuming the same use every hour'**
  String yourTariffBasis(String days);

  /// Title of the sheet where a contract is entered
  ///
  /// In en_EN, this message translates to:
  /// **'What you pay'**
  String get yourTariffSheetTitle;

  /// Switch choosing three banded prices instead of one flat price
  ///
  /// In en_EN, this message translates to:
  /// **'Three prices by band'**
  String get yourTariffBanded;

  /// Explains that banded prices are what a 2.0TD contract has
  ///
  /// In en_EN, this message translates to:
  /// **'For a 2.0TD contract'**
  String get yourTariffBandedHint;

  /// Label of the single price field on a flat contract
  ///
  /// In en_EN, this message translates to:
  /// **'Price per kWh'**
  String get yourTariffFlat;

  /// Label of the peak band price field
  ///
  /// In en_EN, this message translates to:
  /// **'Peak (punta)'**
  String get yourTariffPunta;

  /// Label of the mid band price field
  ///
  /// In en_EN, this message translates to:
  /// **'Mid (llano)'**
  String get yourTariffLlano;

  /// Label of the off-peak band price field
  ///
  /// In en_EN, this message translates to:
  /// **'Off-peak (valle)'**
  String get yourTariffValle;

  /// Helper text saying the price asked for excludes tax
  ///
  /// In en_EN, this message translates to:
  /// **'Before tax'**
  String get yourTariffBeforeTax;

  /// Button removing the stored contract
  ///
  /// In en_EN, this message translates to:
  /// **'Forget my tariff'**
  String get yourTariffForget;

  /// Title of the charge planning screen
  ///
  /// In en_EN, this message translates to:
  /// **'Charge the car'**
  String get chargeTitle;

  /// Button on Best hours opening the charge planner
  ///
  /// In en_EN, this message translates to:
  /// **'Plan a charge'**
  String get chargeOpen;

  /// Explains that the chosen hours need not be consecutive
  ///
  /// In en_EN, this message translates to:
  /// **'The cheapest hours before your deadline, even if they are not in a row.'**
  String get chargeSubtitle;

  /// Label of the field asking how many kWh are needed
  ///
  /// In en_EN, this message translates to:
  /// **'Energy needed (kWh)'**
  String get chargeTarget;

  /// Label of the field asking the charger's power in kW
  ///
  /// In en_EN, this message translates to:
  /// **'Charger power (kW)'**
  String get chargePower;

  /// Label of the control choosing the deadline
  ///
  /// In en_EN, this message translates to:
  /// **'Ready by'**
  String get chargeReadyBy;

  /// How many minutes of a partly used hour the car charges for
  ///
  /// In en_EN, this message translates to:
  /// **'{minutes} min'**
  String chargeMinutes(String minutes);

  /// How much energy the plan delivers in total
  ///
  /// In en_EN, this message translates to:
  /// **'Delivers {energy} kWh'**
  String chargeDelivers(String energy);

  /// The mean price paid across the whole charge
  ///
  /// In en_EN, this message translates to:
  /// **'{price} {unit} on average'**
  String chargeAverage(String price, String unit);

  /// How much energy the deadline leaves undelivered
  ///
  /// In en_EN, this message translates to:
  /// **'{energy} kWh short by then'**
  String chargeShort(String energy);

  /// Heading of the Settings section about which prices are shown
  ///
  /// In en_EN, this message translates to:
  /// **'Prices'**
  String get sectionPrices;

  /// Label of the row choosing which PVPC series to read
  ///
  /// In en_EN, this message translates to:
  /// **'PVPC series'**
  String get seriesLabel;

  /// Name of the series covering the peninsula, Canarias and Baleares
  ///
  /// In en_EN, this message translates to:
  /// **'Peninsula, Canarias and Baleares'**
  String get seriesMainland;

  /// Explains that those three share one published price
  ///
  /// In en_EN, this message translates to:
  /// **'One published price for all three'**
  String get seriesMainlandHint;

  /// Explains that Ceuta y Melilla are published separately
  ///
  /// In en_EN, this message translates to:
  /// **'Its own published price'**
  String get seriesCeutaHint;

  /// Heading of the card describing what the grid was made from today
  ///
  /// In en_EN, this message translates to:
  /// **'Today\'s grid'**
  String get generationTitle;

  /// How much of the day's generation was renewable
  ///
  /// In en_EN, this message translates to:
  /// **'{share} renewable'**
  String generationRenewable(String share);

  /// The day's average carbon intensity per kilowatt-hour
  ///
  /// In en_EN, this message translates to:
  /// **'{grams} per kWh'**
  String generationCarbon(String grams);

  /// Says the figures cover a whole day because no hourly series is published
  ///
  /// In en_EN, this message translates to:
  /// **'For the whole day. Hourly figures are not published.'**
  String get generationDaily;

  /// Button that sends the recommended window to somebody else
  ///
  /// In en_EN, this message translates to:
  /// **'Share the plan'**
  String get sharePlan;

  /// The message sent: what to run, when, and what it costs
  ///
  /// In en_EN, this message translates to:
  /// **'{appliance}: {from} to {to}, about €{cost}'**
  String sharePlanBody(String appliance, String from, String to, String cost);

  /// Label of the switch turning the tomorrow announcement on
  ///
  /// In en_EN, this message translates to:
  /// **'Tomorrow\'s cheapest hour'**
  String get alertTomorrowSwitch;

  /// Explains when the tomorrow announcement arrives
  ///
  /// In en_EN, this message translates to:
  /// **'Told the evening the day ahead is published'**
  String get alertTomorrowHint;

  /// Title of the Sunday evening summary notification
  ///
  /// In en_EN, this message translates to:
  /// **'Your week'**
  String get digestTitle;

  /// How many runs were recorded this week and what they cost
  ///
  /// In en_EN, this message translates to:
  /// **'{count, plural, one{{count} run, €{cost}.} other{{count} runs, €{cost}.}}'**
  String digestBody(int count, String cost);

  /// How many days in a row have a run on them
  ///
  /// In en_EN, this message translates to:
  /// **'{days} days in a row.'**
  String digestStreak(String days);

  /// Label of the switch turning the weekly summary on
  ///
  /// In en_EN, this message translates to:
  /// **'Weekly summary'**
  String get digestSwitch;

  /// Explains when the weekly summary arrives and what it covers
  ///
  /// In en_EN, this message translates to:
  /// **'A Sunday evening look at what you ran'**
  String get digestHint;

  /// Heading of the sheet offering a newer release
  ///
  /// In en_EN, this message translates to:
  /// **'A new version is available'**
  String get updateTitle;

  /// Why updating is worth doing, on the update sheet
  ///
  /// In en_EN, this message translates to:
  /// **'This build is no longer the newest one. Updating brings the latest fixes and corrections.'**
  String get updateBody;

  /// Which release the store is offering. Omitted on Android, where Play reports a version code rather than a name
  ///
  /// In en_EN, this message translates to:
  /// **'Version {version}'**
  String updateVersion(String version);

  /// Button that starts the update
  ///
  /// In en_EN, this message translates to:
  /// **'Update'**
  String get updateNow;

  /// Button that dismisses the update offer for this release
  ///
  /// In en_EN, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// Label on the dashboard tile showing tomorrow's average price
  ///
  /// In en_EN, this message translates to:
  /// **'Tomorrow, on average'**
  String get tomorrowAverageLabel;

  /// Shown on the tomorrow tile before the day-ahead prices are out; time is when they usually are
  ///
  /// In en_EN, this message translates to:
  /// **'After {time}'**
  String tomorrowPendingValue(String time);

  /// Explains the pending time on the tomorrow tile
  ///
  /// In en_EN, this message translates to:
  /// **'When the day-ahead prices are published'**
  String get tomorrowPendingDetail;

  /// Tomorrow's average is this many percent cheaper than today's
  ///
  /// In en_EN, this message translates to:
  /// **'{percent}% below today'**
  String tomorrowBelow(String percent);

  /// Tomorrow's average is this many percent dearer than today's
  ///
  /// In en_EN, this message translates to:
  /// **'{percent}% above today'**
  String tomorrowAbove(String percent);

  /// Tomorrow's average is within a percent or two of today's
  ///
  /// In en_EN, this message translates to:
  /// **'About the same as today'**
  String get tomorrowLevel;

  /// Tomorrow's cheapest interval, when no comparison with today can be made
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest at {period}'**
  String tomorrowCheapestAt(String period);

  /// Label over what running the appliance in the recommended slot costs
  ///
  /// In en_EN, this message translates to:
  /// **'Costs about'**
  String get windowCostLabel;

  /// Label over what the recommended slot saves
  ///
  /// In en_EN, this message translates to:
  /// **'Saves about'**
  String get windowSavingLabel;

  /// What the saving is measured against
  ///
  /// In en_EN, this message translates to:
  /// **'against the priciest slot'**
  String get windowSavingDetail;

  /// Label of the quiet hours switch, and the name of the silent notification channel
  ///
  /// In en_EN, this message translates to:
  /// **'Quiet hours'**
  String get quietHoursTitle;

  /// Explains that alerts during quiet hours are delivered silently, not dropped
  ///
  /// In en_EN, this message translates to:
  /// **'Alerts still arrive, without sound or vibration'**
  String get quietHoursHint;

  /// Label of the row choosing when quiet hours start
  ///
  /// In en_EN, this message translates to:
  /// **'From'**
  String get quietHoursFrom;

  /// Label of the row choosing when quiet hours end
  ///
  /// In en_EN, this message translates to:
  /// **'Until'**
  String get quietHoursUntil;

  /// Action button on an alert notification that opens the screen it is about
  ///
  /// In en_EN, this message translates to:
  /// **'Show'**
  String get notificationShow;

  /// The headline when the best slot has already started; end is its closing time.
  ///
  /// In en_EN, this message translates to:
  /// **'Start now, cheap until {end}'**
  String startNowUntil(String end);

  /// Label for the cheapest interval not yet over, once the day's cheapest has passed.
  ///
  /// In en_EN, this message translates to:
  /// **'Cheapest still to come'**
  String get cheapestStillToCome;

  /// Caption stating every price on the screen includes tax.
  ///
  /// In en_EN, this message translates to:
  /// **'Prices shown include tax.'**
  String get pricesIncludeTax;

  /// Caption on the compare screen: tariffs include tax, the wholesale market does not.
  ///
  /// In en_EN, this message translates to:
  /// **'Tariff prices include tax. The wholesale market is shown before tax.'**
  String get compareTaxNote;

  /// Note on a price series whose figures today match the default series, named by source.
  ///
  /// In en_EN, this message translates to:
  /// **'Same prices as {source} today'**
  String sameAsSourceToday(String source);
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
    'ar',
    'ca',
    'de',
    'en',
    'es',
    'eu',
    'fr',
    'gl',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'uk',
    'zh',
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
    case 'ar':
      {
        switch (locale.countryCode) {
          case 'SA':
            return AppLocalizationsArSa();
        }
        break;
      }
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
    case 'fr':
      {
        switch (locale.countryCode) {
          case 'FR':
            return AppLocalizationsFrFr();
        }
        break;
      }
    case 'gl':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsGlEs();
        }
        break;
      }
    case 'it':
      {
        switch (locale.countryCode) {
          case 'IT':
            return AppLocalizationsItIt();
        }
        break;
      }
    case 'nl':
      {
        switch (locale.countryCode) {
          case 'NL':
            return AppLocalizationsNlNl();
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
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'ro':
      {
        switch (locale.countryCode) {
          case 'RO':
            return AppLocalizationsRoRo();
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
    case 'sv':
      {
        switch (locale.countryCode) {
          case 'SE':
            return AppLocalizationsSvSe();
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
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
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
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
