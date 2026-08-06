part of 'analytic_datasource.dart';

final class Analytic extends AnalyticsDatasource {
  Analytic(FirebaseAnalytics analytics) : _analytics = analytics;

  final FirebaseAnalytics _analytics;

  @override
  FirebaseAnalytics get analytics => _analytics;

  /// Turns collection off, at both of the levels Firebase keeps it at.
  ///
  /// ## Why two calls and not one
  ///
  /// Firebase has two separate switches and this used to touch only one of
  /// them. `FirebaseApp.setAutomaticDataCollectionEnabled` is the app-wide
  /// default; `FirebaseAnalytics.setAnalyticsCollectionEnabled` is Analytics'
  /// own, and Analytics reads its own before it reads the app's. Setting the
  /// app flag alone therefore left Analytics doing whatever the manifest and
  /// the plist said, which is not what a switch labelled "Data Collection and
  /// Usage" claims to do.
  ///
  /// The read below stays on the app flag: it is the only one of the two with
  /// a getter, and the two are now always written together, so it answers for
  /// both.
  @override
  Future<void> disableAutomaticDataCollectionEnabled() async {
    await _analytics.setAnalyticsCollectionEnabled(false);
    await _analytics.app.setAutomaticDataCollectionEnabled(false);
  }

  /// Turns collection on, at both levels. See the note above.
  @override
  Future<void> enableAutomaticDataCollectionEnabled() async {
    await _analytics.setAnalyticsCollectionEnabled(true);
    await _analytics.app.setAutomaticDataCollectionEnabled(true);
  }

  @override
  bool get isAutomaticDataCollectionEnabled =>
      _analytics.app.isAutomaticDataCollectionEnabled;
}
