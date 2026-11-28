import 'package:local_crashlytics/local_crashlytics.dart';
import 'package:local_firebase/local_firebase.dart';

part 'gdpr.dart';

sealed class GdprLocalDatasource {
  Future<void> enableAutomaticDataCollectionEnabled();
  Future<void> disableAutomaticDataCollectionEnabled();
  bool get isAutomaticDataCollectionEnabled;
}
