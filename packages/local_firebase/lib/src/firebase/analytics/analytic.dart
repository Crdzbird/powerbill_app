part of 'analytic_datasource.dart';

final class Analytic extends AnalyticsDatasource {
  Analytic(FirebaseAnalytics analytics) : _analytics = analytics;

  final FirebaseAnalytics _analytics;

  @override
  FirebaseAnalytics get analytics => _analytics;

  @override
  Future<void> disableAutomaticDataCollectionEnabled() =>
      _analytics.app.setAutomaticDataCollectionEnabled(false);

  @override
  Future<void> enableAutomaticDataCollectionEnabled() =>
      _analytics.app.setAutomaticDataCollectionEnabled(true);

  @override
  bool get isAutomaticDataCollectionEnabled =>
      _analytics.app.isAutomaticDataCollectionEnabled;
}
