import 'package:firebase_analytics/firebase_analytics.dart';

part 'analytic.dart';

sealed class AnalyticsDatasource {
  Future<void> disableAutomaticDataCollectionEnabled();
  Future<void> enableAutomaticDataCollectionEnabled();
  bool get isAutomaticDataCollectionEnabled;
  FirebaseAnalytics get analytics;
}
