import 'dart:async';

import 'package:floor_community/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

part 'catalog_storage.g.dart';

@Entity(tableName: 'catalog_entries')
class CatalogEntry {
  const CatalogEntry(this.key, this.payload);
  @primaryKey
  final String key;
  final String payload;
}

@dao
abstract class CatalogDao {
  @Query('SELECT * FROM catalog_entries WHERE key = :key')
  Future<CatalogEntry?> find(String key);
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> put(CatalogEntry entry);
}

@Database(version: 1, entities: [CatalogEntry])
abstract class CatalogDatabase extends FloorDatabase {
  CatalogDao get catalog;
  static Future<CatalogDatabase> open(String path) =>
      $FloorCatalogDatabase.databaseBuilder(path).build();
}
