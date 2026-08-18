import 'package:flutter/services.dart';

/// The lock-screen countdown, over the channel the iOS half answers on.
///
/// One activity at a time, and the native side enforces that: starting a
/// second replaces the first rather than stacking two cards that both claim to
/// be the cheapest window.
///
/// Every word it shows is passed in already translated. The extension that
/// draws it renders in its own process with no reach into the app's
/// localisations, exactly like the home-screen widget.
class LiveActivity {
  /// Creates the client, optionally over a different channel for tests.
  const LiveActivity({this._channel = _defaultChannel});

  static const MethodChannel _defaultChannel = MethodChannel(
    'ni.devotion.powerbill/live_activity',
  );

  final MethodChannel _channel;

  /// Whether a countdown can be shown at all.
  ///
  /// False on Android, on iOS before 16.2, and whenever somebody has turned
  /// Live Activities off for this app. All three are answers rather than
  /// errors, and all three mean the same thing here: do not offer it.
  Future<bool> get isSupported async =>
      await _ask<bool>('isSupported') ?? false;

  /// Shows a window counting down, replacing whatever was showing.
  ///
  /// [startsAt] and [endsAt] both travel, because iOS renders the countdown
  /// itself from those two instants and goes on rendering it with the phone
  /// locked and this app dead. Nothing here ticks.
  Future<bool> show({
    required String title,
    required String appliance,
    required String unit,
    required String price,
    required String waiting,
    required String running,
    required DateTime startsAt,
    required DateTime endsAt,
  }) async {
    final started = await _ask<bool>('start', {
      'title': title,
      'appliance': appliance,
      'unit': unit,
      'price': price,
      'waiting': waiting,
      'running': running,
      'startsAt': startsAt.toUtc().millisecondsSinceEpoch,
      'endsAt': endsAt.toUtc().millisecondsSinceEpoch,
    });
    return started ?? false;
  }

  /// Takes the countdown off the lock screen.
  Future<void> hide() => _ask<bool>('end');

  /// Calls the platform, or gives up quietly.
  ///
  /// A countdown is an extra. Nothing about it is worth an error reaching a
  /// screen, and the two failures that can actually happen say nothing a
  /// person could act on: no native half registered, which is every test and
  /// every Android build, and a refusal from ActivityKit, which usually means
  /// too many activities are already on screen across all apps.
  Future<T?> _ask<T>(String method, [Map<String, Object?>? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
