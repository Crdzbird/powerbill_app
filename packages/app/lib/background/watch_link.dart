import 'package:flutter/services.dart';

/// Sending the day to a paired watch: an Apple Watch over WatchConnectivity,
/// a Wear OS watch over the Wearable Data Layer.
///
/// The watch cannot read the App Group the home-screen widget reads. App
/// Groups are shared between an app and its extensions, which live on the same
/// device; a watch app is a separate installation on separate hardware. So the
/// day is sent rather than shared.
///
/// Everything travels already translated and already rendered, exactly as it
/// does for the widget. A watch app has no more reach into this app's
/// localisations than an extension does.
class WatchLink {
  /// Creates the client, optionally over a different channel for tests.
  const WatchLink({this._channel = _defaultChannel});

  static const MethodChannel _defaultChannel = MethodChannel(
    'ni.devotion.powerbill/watch',
  );

  final MethodChannel _channel;

  /// Hands [payload] to the watch, and says whether it went.
  ///
  /// False on every ordinary refusal: no watch paired, the app not installed
  /// on it, the session not activated, no Play services, or a test. None of
  /// those are worth telling anybody about, and the price screen must not care
  /// whether somebody owns a watch.
  Future<bool> publish(String payload) async {
    if (payload.isEmpty) return false;
    try {
      final sent = await _channel.invokeMethod<bool>('publish', {
        'payload': payload,
      });
      return sent ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
