import 'dart:ui';

import 'package:app/models/extensions/widget_interval_extension.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The URI the Android widget wakes Dart with when its day has run out.
const String widgetRefreshHost = 'refresh-tariff-day';

/// Fetches today's prices and hands them to the home-screen widget, with no
/// app running and no UI anywhere.
///
/// ## Why this exists
///
/// The widget renders whatever it was last given. Once the published day ends
/// it has nothing to show, and until now it stayed that way until somebody
/// happened to open the app — which for a widget whose whole purpose is to be
/// glanced at is the wrong way round.
///
/// ## What it can and cannot assume
///
/// This runs in a background isolate spawned by WorkManager. It shares
/// nothing with the app: no database handle, no Dio, no providers, no widget
/// tree. Everything it needs is built here and closed again. Dart-defines
/// survive, because they are compile-time constants rather than state.
///
/// It must not throw. A worker that fails is retried by WorkManager, and a
/// crash loop woken by an alarm is a battery complaint.
@pragma('vm:entry-point')
Future<void> refreshWidgetInBackground(Uri? uri) async {
  if (uri != null && uri.host != widgetRefreshHost) return;

  // Before the first request, not after it: there is no widget tree out here
  // so ApiLanguageSync never runs, and the fetch below would otherwise go out
  // with no language and come back rendered in Spanish.
  final language = await _languageTag();
  ApiLanguage.tag = language;

  final database = PowerbillDatabase();
  try {
    final repository = PowerbillUsecase(
      powerbillApiClient: PowerbillApiClient(),
      powerbillDao: database.powerbillDao,
    );

    // The publisher's day, resolved from data rather than the device clock —
    // the same rule the rest of the app follows.
    final day = await repository.currentTariffDay();
    final (error, fetched) = await repository.fetchByDate(day);
    if (error != null) return;

    final stored = fetched ?? await repository.getPowerbillByDate(day);
    if (stored.isEmpty) return;

    await const HomeWidgetPublisher(
      iOSAppGroupId: powerbillAppGroupId,
    ).publishDay(day, stored, l10n: await _localizations(language));
  } on Object {
    // Swallowed on purpose: see the class doc. The widget keeps showing its
    // empty state and the alarm will try again.
    return;
  } finally {
    await database.close();
  }
}

/// The strings for [tag], loaded without a widget tree.
///
/// Falls back to English — a widget in the wrong language is a smaller failure
/// than a widget with no prices.
Future<AppLocalizations> _localizations(String tag) async {
  final locale = Locale(tag.split(RegExp('[_-]')).first);
  if (!AppLocalizations.delegate.isSupported(locale)) {
    return AppLocalizations.delegate.load(const Locale('en'));
  }
  return AppLocalizations.delegate.load(locale);
}

/// The language the user picked, or the platform's.
Future<String> _languageTag() async {
  String? stored;
  try {
    final preferences = Preferences(
      await SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      ),
      SharedPreferencesAsync(),
    );
    stored = preferences.read<String>(PreferencesEnum.language.cachedName);
  } on Object {
    stored = null;
  }

  return (stored != null && stored.isNotEmpty)
      ? stored
      : PlatformDispatcher.instance.locale.languageCode;
}
