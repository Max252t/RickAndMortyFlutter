import 'dart:convert';

import '../../../common/platform/export_result.dart';
import '../../../common/platform/file_export.dart';
import '../domain/character_model.dart';
import 'data_sources/local_character_data_source.dart';
import 'mappers/stored_character_mapper.dart';

class FavoritesRepository {
  const FavoritesRepository(this.local);
  final ILocalCharacterDataSource local;
  Future<List<CharacterModel>> load() => local.readFavorites();
  Future<void> save(List<CharacterModel> items) => local.saveFavorites(items);
  Future<ExportResult> export(List<CharacterModel> items) => exportFile(
    const JsonEncoder.withIndent('  ')
        .convert(items.map((item) => item.toStored()).toList()),
  );
}
