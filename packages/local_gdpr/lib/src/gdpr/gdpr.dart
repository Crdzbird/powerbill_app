part of 'gdpr_datasource.dart';

final class Gdpr extends GdprLocalDatasource {
  Gdpr(AnalyticsDatasource analyticsDatasource)
    : _analyticsDatasource = analyticsDatasource;

  final AnalyticsDatasource _analyticsDatasource;

  @override
  Future<void> disableAutomaticDataCollectionEnabled() =>
      _analyticsDatasource.disableAutomaticDataCollectionEnabled();

  @override
  Future<void> enableAutomaticDataCollectionEnabled() =>
      _analyticsDatasource.enableAutomaticDataCollectionEnabled();

  @override
  bool get isAutomaticDataCollectionEnabled =>
      _analyticsDatasource.isAutomaticDataCollectionEnabled;
}
