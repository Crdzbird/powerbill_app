part of 'gdpr_datasource.dart';

/// The one consent answer, applied to analytics and to crash reports alike.
///
/// Crash reports follow analytics rather than having a question of their own:
/// both are data about how the app is used, and the sheet asks once.
final class Gdpr extends GdprLocalDatasource {
  Gdpr(AnalyticsDatasource analyticsDatasource, {this._crashReports})
    : _analyticsDatasource = analyticsDatasource;

  final AnalyticsDatasource _analyticsDatasource;
  final CrashlyticsDatasource? _crashReports;

  @override
  Future<void> disableAutomaticDataCollectionEnabled() async {
    await _analyticsDatasource.disableAutomaticDataCollectionEnabled();
    await _crashReports?.setCollection(allowed: false);
  }

  @override
  Future<void> enableAutomaticDataCollectionEnabled() async {
    await _analyticsDatasource.enableAutomaticDataCollectionEnabled();
    await _crashReports?.setCollection(allowed: true);
  }

  @override
  bool get isAutomaticDataCollectionEnabled =>
      _analyticsDatasource.isAutomaticDataCollectionEnabled;
}
