// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.app.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $DatabaseAppBuilderContract {
  /// Adds migrations to the builder.
  $DatabaseAppBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $DatabaseAppBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<DatabaseApp> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorDatabaseApp {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $DatabaseAppBuilderContract databaseBuilder(String name) =>
      _$DatabaseAppBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $DatabaseAppBuilderContract inMemoryDatabaseBuilder() =>
      _$DatabaseAppBuilder(null);
}

class _$DatabaseAppBuilder implements $DatabaseAppBuilderContract {
  _$DatabaseAppBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $DatabaseAppBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $DatabaseAppBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<DatabaseApp> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$DatabaseApp();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$DatabaseApp extends DatabaseApp {
  _$DatabaseApp([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  PowerbillDao? _powerbillDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `PowerbillEntity` (`id` INTEGER NOT NULL, `date` INTEGER NOT NULL, `start` INTEGER NOT NULL, `end` INTEGER NOT NULL, `amount` REAL NOT NULL, `ivaAmount` REAL NOT NULL, `currency` TEXT NOT NULL, `cheapest` INTEGER NOT NULL, PRIMARY KEY (`id`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  PowerbillDao get powerbillDao {
    return _powerbillDaoInstance ??= _$PowerbillDao(database, changeListener);
  }
}

class _$PowerbillDao extends PowerbillDao {
  _$PowerbillDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _powerbillEntityInsertionAdapter = InsertionAdapter(
            database,
            'PowerbillEntity',
            (PowerbillEntity item) => <String, Object?>{
                  'id': item.id,
                  'date': _dateTimeConverter.encode(item.date),
                  'start': _dateTimeConverter.encode(item.start),
                  'end': _dateTimeConverter.encode(item.end),
                  'amount': item.amount,
                  'ivaAmount': item.ivaAmount,
                  'currency': item.currency,
                  'cheapest': item.cheapest ? 1 : 0
                }),
        _powerbillEntityUpdateAdapter = UpdateAdapter(
            database,
            'PowerbillEntity',
            ['id'],
            (PowerbillEntity item) => <String, Object?>{
                  'id': item.id,
                  'date': _dateTimeConverter.encode(item.date),
                  'start': _dateTimeConverter.encode(item.start),
                  'end': _dateTimeConverter.encode(item.end),
                  'amount': item.amount,
                  'ivaAmount': item.ivaAmount,
                  'currency': item.currency,
                  'cheapest': item.cheapest ? 1 : 0
                }),
        _powerbillEntityDeletionAdapter = DeletionAdapter(
            database,
            'PowerbillEntity',
            ['id'],
            (PowerbillEntity item) => <String, Object?>{
                  'id': item.id,
                  'date': _dateTimeConverter.encode(item.date),
                  'start': _dateTimeConverter.encode(item.start),
                  'end': _dateTimeConverter.encode(item.end),
                  'amount': item.amount,
                  'ivaAmount': item.ivaAmount,
                  'currency': item.currency,
                  'cheapest': item.cheapest ? 1 : 0
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<PowerbillEntity> _powerbillEntityInsertionAdapter;

  final UpdateAdapter<PowerbillEntity> _powerbillEntityUpdateAdapter;

  final DeletionAdapter<PowerbillEntity> _powerbillEntityDeletionAdapter;

  @override
  Future<PowerbillEntity?> getPowerbillById(int id) async {
    return _queryAdapter.query('SELECT * FROM PowerbillEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0),
        arguments: [id]);
  }

  @override
  Future<List<PowerbillEntity>> getPowerbillByDate(DateTime date) async {
    return _queryAdapter.queryList(
        'SELECT * FROM PowerbillEntity WHERE date = ?1',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0),
        arguments: [_dateTimeConverter.encode(date)]);
  }

  @override
  Future<PowerbillEntity?> getCheapestPowerbillToday() async {
    return _queryAdapter.query(
        'SELECT * FROM PowerbillEntity where cheapest = true order by date desc limit 1',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0));
  }

  @override
  Future<List<PowerbillEntity>> getAllPowerbills() async {
    return _queryAdapter.queryList('SELECT * FROM PowerbillEntity',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0));
  }

  @override
  Future<List<PowerbillEntity>> getPowerbillsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    return _queryAdapter.queryList(
        'SELECT * FROM PowerbillEntity WHERE date >= ?1 AND date <= ?2',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0),
        arguments: [
          _dateTimeConverter.encode(startDate),
          _dateTimeConverter.encode(endDate)
        ]);
  }

  @override
  Future<List<PowerbillEntity>> getAllCheapestPowerbills() async {
    return _queryAdapter.queryList(
        'SELECT * FROM PowerbillEntity where cheapest = true',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0));
  }

  @override
  Future<void> deleteAllPowerbills() async {
    await _queryAdapter.queryNoReturn('DELETE FROM PowerbillEntity');
  }

  @override
  Future<void> deletePowerbillByDate(DateTime date) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM PowerbillEntity WHERE date = ?1',
        arguments: [_dateTimeConverter.encode(date)]);
  }

  @override
  Future<PowerbillEntity?> recordsExist(DateTime date) async {
    return _queryAdapter.query(
        'SELECT * FROM PowerbillEntity WHERE date = ?1 limit 1',
        mapper: (Map<String, Object?> row) => PowerbillEntity(
            id: row['id'] as int,
            date: _dateTimeNullConverter.decode(row['date'] as int),
            start: _dateTimeNullConverter.decode(row['start'] as int),
            end: _dateTimeNullConverter.decode(row['end'] as int),
            amount: row['amount'] as double?,
            ivaAmount: row['ivaAmount'] as double?,
            currency: row['currency'] as String?,
            cheapest: (row['cheapest'] as int) != 0),
        arguments: [_dateTimeConverter.encode(date)]);
  }

  @override
  Future<List<DateTime>> getUniqueDates() async {
    return _queryAdapter.queryList(
        'SELECT DISTINCT date from PowerbillEntity ORDER BY date ASC',
        mapper: (Map<String, Object?> row) =>
            _dateTimeConverter.decode(row.values.first as int));
  }

  @override
  Future<void> insertPowerbill(PowerbillEntity powerbill) async {
    await _powerbillEntityInsertionAdapter.insert(
        powerbill, OnConflictStrategy.replace);
  }

  @override
  Future<List<int>> insertPowerbills(List<PowerbillEntity> powerbills) {
    return _powerbillEntityInsertionAdapter.insertListAndReturnIds(
        powerbills, OnConflictStrategy.replace);
  }

  @override
  Future<void> updatePowerbill(PowerbillEntity powerbill) async {
    await _powerbillEntityUpdateAdapter.update(
        powerbill, OnConflictStrategy.abort);
  }

  @override
  Future<void> deletePowerbill(PowerbillEntity powerbill) async {
    await _powerbillEntityDeletionAdapter.delete(powerbill);
  }
}

// ignore_for_file: unused_element
final _dateTimeConverter = DateTimeConverter();
final _dateTimeNullConverter = DateTimeNullConverter();
