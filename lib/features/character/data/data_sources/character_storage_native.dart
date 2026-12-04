import 'package:catalog_storage/catalog_storage.dart';

class CharacterStorage {
  late final _database = CatalogDatabase.open();

  Future<String?> read(String key) async {
    final database = await _database;
    return (await database.catalog.find(key))?.payload;
  }

  Future<void> write(String key, String payload) async {
    final database = await _database;
    await database.catalog.put(CatalogEntry(key, payload));
  }
}
