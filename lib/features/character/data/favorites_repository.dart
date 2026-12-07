import 'dart:convert';

import '../../../common/platform/export_result.dart';
import '../../../common/platform/file_export.dart';
import '../domain/character_model.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/local_character_data_source.dart';
import 'mappers/stored_character_mapper.dart';

class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalCharacterDataSource _local;

  @override
  Future<List<CharacterModel>> load() async => [
    for (final item in await _local.readFavorites()) item.toModel(),
  ];

  @override
  Future<void> save(List<CharacterModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<CharacterModel> items) async {
    try {
      final json = const JsonEncoder.withIndent('  ')
          .convert([for (final item in items) item.toStored()]);
      return await exportFile(json);
    } catch (_) {
      return const ExportFailed();
    }
  }
}
