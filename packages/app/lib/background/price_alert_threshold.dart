import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:local_preferences/local_preferences.dart';

/// The price somebody asked to be told about.
///
/// Kept as the taxed figure, which is the one shown largest on the dashboard
/// and therefore the one anybody has in mind when they pick a price to wait
/// for. The published amounts are untaxed, so the planner is handed
/// [alertThresholdUntaxed] and never sees the tax convention at all.
extension PriceAlertThreshold on PreferencesDataSource {
  /// Where the figure sits before anybody has moved it.
  ///
  /// Around the cheap end of a normal Spanish day rather than a round zero:
  /// a threshold nothing can reach would make the switch look broken, and a
  /// threshold everything reaches would make it noise.
  static final Decimal defaultThreshold = Decimal.parse('0.15');

  /// How far the stepper moves, and the smallest difference worth setting.
  static final Decimal step = Decimal.parse('0.01');

  /// The lowest offered. Below this the alert would effectively never fire.
  static final Decimal minimum = Decimal.parse('0.01');

  /// The highest offered. Above this it would fire most hours of most days.
  static final Decimal maximum = Decimal.parse('0.50');

  /// The chosen figure, tax included, as shown to the person who chose it.
  Decimal get alertThreshold =>
      Decimal.tryParse(read<String>(_key) ?? '') ?? defaultThreshold;

  /// The same figure in the terms the published amounts are in.
  Decimal get alertThresholdUntaxed => alertThreshold.withoutIva;

  /// Records a new figure, clamped to what the stepper offers.
  ///
  /// Clamped here rather than at the widget, so a value that arrives from
  /// anywhere else cannot put the alert somewhere the UI could not show.
  Future<void> setAlertThreshold(Decimal value) {
    final bounded = value < minimum
        ? minimum
        : value > maximum
        ? maximum
        : value;
    return write<String>(_key, value: bounded.toString());
  }

  static String get _key => PreferencesEnum.alertThresholdPrice.cachedName;
}

/// Reaching the chosen price from the scheduler, which owns the preferences.
extension SchedulerThreshold on PriceAlertScheduler {
  /// The price to watch for, and the figure the threshold row edits.
  Decimal get threshold => preferences.alertThreshold;

  /// Records a new figure. Does not reschedule.
  Future<void> setThreshold(Decimal value) =>
      preferences.setAlertThreshold(value);
}
