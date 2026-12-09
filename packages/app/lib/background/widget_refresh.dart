import 'dart:ui';
import 'package:app/background/isolate_preferences.dart';
import 'package:app/background/watch_link.dart';
import 'package:app/background/widget_day_lookup.dart';
import 'package:app/crash/crash_reporting.dart';
import 'package:app/models/extensions/widget_interval_extension.dart';
import 'package:birdy_logger/birdy_logger.dart';
import 'package:device_key/device_key.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The URI the Android widget wakes Dart with when its day has run out.
const String widgetRefreshHost = 'refresh-tariff-day';

/// Hands today's prices to the home-screen widget, with no app running and no
/// UI anywhere, from the database when it already has them and from the
/// network only when it does not.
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
  DartPluginRegistrant.ensureInitialized();
  if (uri != null && uri.host != widgetRefreshHost) return;
  await startBackgroundCrashReporting();

  // Before the first request, not after it: there is no widget tree out here
  // so ApiLanguageSync never runs, and the fetch below would otherwise go out
  // with no language and come back rendered in Spanish.
  final language = await IsolatePreferences.language();
  ApiLanguage.tag = language;

  final database = PowerbillDatabase();
  try {
    final repository = PowerbillUsecase(
      powerbillApiClient: PowerbillApiClient(
        deviceKeys: PlatformDeviceKeys.shared,
      ),
      powerbillDao: database.powerbillDao,
      // The widget shows the same series the app does. Without this a
      // household in Ceuta would read one price in the app and another on the
      // home screen, with nothing to say which was theirs.
      selection: await IsolatePreferences.series(),
    );

    final found = await widgetDayAt(repository, now: DateTime.now());
    if (found == null) return;
    final (day, stored) = found;

    await publishDayWithTomorrow(
      HomeWidgetPublisher(
        iOSAppGroupId: powerbillAppGroupId,
        onPublished: const WatchLink().publish,
      ),
      day,
      stored,
      l10n: await _localizations(language),
      repository: repository,
    );
  } on Object catch (error, stackTrace) {
    'widget refresh failed'.blog(
      tag: 'widget_refresh',
      level: LogEnum.error,
      error: error,
      stackTrace: stackTrace,
    );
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
    return await AppLocalizations.delegate.load(const Locale('en'));
  }
  return await AppLocalizations.delegate.load(locale);
}
