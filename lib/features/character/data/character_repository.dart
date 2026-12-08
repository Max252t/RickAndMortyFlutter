import 'package:rickandmortyflutter/common/network/load_exception.dart';
import 'package:rickandmortyflutter/features/character/data/data_sources/i_character_data_source.dart';
import 'package:rickandmortyflutter/features/character/data/mappers/character_mapper.dart';
import 'package:rickandmortyflutter/features/character/domain/character_model.dart';
import 'package:rickandmortyflutter/features/character/domain/character_page_model.dart';
import 'package:rickandmortyflutter/features/character/domain/i_character_repository.dart';

import 'data_sources/local_character_data_source.dart';
import 'dto/stored_character_page_dto.dart';
import 'mappers/stored_character_mapper.dart';

final class CharacterRepository implements ICharacterRepository {
  const CharacterRepository(this._dataSource, this._local);
  final ILocalCharacterDataSource _local;

  final ICharacterDataSource _dataSource;

  static const int _residentsLimit = 20;

  @override
  Future<CharacterPageModel> getCharacters({
    required int page,
    String name = '',
  }) async {
    final query = name.trim();
    try {
      final dto = await _dataSource.getCharacters(page: page, name: query);
      final result = dto.toModel();
      await _local.savePage(
        query,
        page,
        StoredCharacterPageDto(
          items: [for (final item in result.items) item.toStored()],
          hasMore: result.hasMore,
        ),
      );
      return result;
    } on NotFoundException {
      await _local.savePage(
        query,
        page,
        const StoredCharacterPageDto(items: [], hasMore: false),
      );
      return CharacterPageModel.empty;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final saved = await _local.readPage(query, page);
      if (saved == null) rethrow;
      return CharacterPageModel(
        items: [for (final item in saved.items) item.toModel()],
        hasMore: saved.hasMore,
        fromCache: true,
      );
    }
  }

  @override
  Future<CharacterModel> getCharacter(int id) async {
    try {
      final result = (await _dataSource.getCharacter(id)).toModel();
      await _local.saveCharacter(result.toStored());
      return result;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final saved = await _local.readCharacter(id);
      if (saved != null) return saved.toModel();
      for (final entry in await _local.readFavorites()) {
        if (entry.id == id) return entry.toModel();
      }
      rethrow;
    }
  }

  @override
  Future<List<CharacterModel>> getResidents(
    int locationId, {
    int? exceptId,
  }) async {
    final location = await _dataSource.getLocation(locationId);
    final ids = location.residentIds
        .where((id) => id != exceptId)
        .take(_residentsLimit);
    final dtos = await Future.wait([
      for (final id in ids) _dataSource.getCharacter(id),
    ]);
    return [for (final dto in dtos) dto.toModel()];
  }
}
