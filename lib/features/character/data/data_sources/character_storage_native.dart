import 'package:catalog_storage/catalog_storage.dart';
import 'package:path_provider/path_provider.dart';

class CharacterStorage {
  late final _database = _openDatabase();

  Future<CatalogDatabase> _openDatabase() async {
    final directory = await getApplicationSupportDirectory();
    await directory.create(recursive: true);
    return CatalogDatabase.open(
      directory.uri.resolve('catalog.db').toFilePath(),
    );
  }

  Future<String?> read(String key) async {
    final database = await _database;
    return (await database.catalog.find(key))?.payload;
  }

  Future<void> write(String key, String payload) async {
    final database = await _database;
    await database.catalog.put(CatalogEntry(key, payload));
  }
}
