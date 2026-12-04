import '../domain/character_model.dart';
import 'data_sources/local_character_data_source.dart';

class FavoritesRepository {
  const FavoritesRepository(this.local);
  final ILocalCharacterDataSource local;
  Future<List<CharacterModel>> load() => local.readFavorites();
  Future<void> save(List<CharacterModel> items) => local.saveFavorites(items);
}
