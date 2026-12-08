// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_storage.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $CatalogDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $CatalogDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $CatalogDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<CatalogDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorCatalogDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $CatalogDatabaseBuilderContract databaseBuilder(String name) =>
      _$CatalogDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $CatalogDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$CatalogDatabaseBuilder(null);
}

class _$CatalogDatabaseBuilder implements $CatalogDatabaseBuilderContract {
  _$CatalogDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $CatalogDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $CatalogDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<CatalogDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$CatalogDatabase();
    database.database = await database.open(path, _migrations, _callback);
    return database;
  }
}

class _$CatalogDatabase extends CatalogDatabase {
  _$CatalogDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  CatalogDao? _catalogInstance;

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
          database,
          startVersion,
          endVersion,
          migrations,
        );

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
          'CREATE TABLE IF NOT EXISTS `catalog_entries` (`key` TEXT NOT NULL, `payload` TEXT NOT NULL, PRIMARY KEY (`key`))',
        );

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  CatalogDao get catalog {
    return _catalogInstance ??= _$CatalogDao(database, changeListener);
  }
}

class _$CatalogDao extends CatalogDao {
  _$CatalogDao(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _catalogEntryInsertionAdapter = InsertionAdapter(
        database,
        'catalog_entries',
        (CatalogEntry item) => <String, Object?>{
          'key': item.key,
          'payload': item.payload,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<CatalogEntry> _catalogEntryInsertionAdapter;

  @override
  Future<CatalogEntry?> find(String key) async {
    return _queryAdapter.query(
      'SELECT * FROM catalog_entries WHERE key = ?1',
      mapper: (Map<String, Object?> row) =>
          CatalogEntry(row['key'] as String, row['payload'] as String),
      arguments: [key],
    );
  }

  @override
  Future<void> put(CatalogEntry entry) async {
    await _catalogEntryInsertionAdapter.insert(
      entry,
      OnConflictStrategy.replace,
    );
  }
}
