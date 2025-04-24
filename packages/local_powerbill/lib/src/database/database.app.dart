import 'dart:async';

import 'package:dart_envs/dart_envs.dart';
import 'package:floor/floor.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_powerbill/src/database/converter/date_time.converter.dart';
import 'package:local_powerbill/src/database/converter/date_time.null.converter.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

part 'database.app.g.dart';

@Database(version: 1, entities: [PowerbillEntity])
@TypeConverters([DateTimeConverter, DateTimeNullConverter])
abstract class DatabaseApp extends FloorDatabase {
  PowerbillDao get powerbillDao;

  static Future<DatabaseApp> getInstance() =>
      $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build();
}
