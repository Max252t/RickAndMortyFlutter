import 'dart:convert';

import 'package:catalog_storage/catalog_storage.dart';

import '../dto/stored_character_dto.dart';
import '../mappers/stored_character_mapper.dart';
import '../../domain/character_model.dart';
import '../../domain/character_page_model.dart';

abstract interface class ILocalCharacterDataSource {
  Future<CharacterPageModel?> readPage(String query, int page);
  Future<void> savePage(String query, int page, CharacterPageModel value);
  Future<CharacterModel?> readCharacter(int id);
  Future<void> saveCharacter(CharacterModel value);
  Future<List<CharacterModel>> readFavorites();
  Future<void> saveFavorites(List<CharacterModel> values);
}

class LocalCharacterDataSource implements ILocalCharacterDataSource {
  late final _database = CatalogDatabase.open();
  Future<void> _write(String key, String json) async =>
      (await _database).catalog.put(CatalogEntry(key, json));
  static const _favorites = 'characters.favorites';
  static String _page(String query, int page) => 'characters.page.$page.$query';
  static String _detail(int id) => 'characters.detail.$id';

  Future<T?> _read<T>(String key, T Function(dynamic) decode) async {
    try {
      final value = (await (await _database).catalog.find(key))?.payload;
      return value == null ? null : decode(jsonDecode(value));
    } catch (_) {
      return null;
    }
  }

  List<CharacterModel> _items(dynamic values) => [
    for (final item in values as List)
      StoredCharacterDto.fromJson(item as Map<String, dynamic>).toModel(),
  ];
  @override
  Future<CharacterPageModel?> readPage(String query, int page) => _read(
    _page(query, page),
    (json) => CharacterPageModel(
      items: _items(json['items']),
      hasMore: json['hasMore'] as bool,
      fromCache: true,
    ),
  );
  @override
  Future<void> savePage(String query, int page, CharacterPageModel value) =>
      _write(
        _page(query, page),
        jsonEncode({
          'items': value.items.map((c) => c.toStored()).toList(),
          'hasMore': value.hasMore,
        }),
      );
  @override
  Future<CharacterModel?> readCharacter(int id) => _read(
    _detail(id),
    (json) =>
        StoredCharacterDto.fromJson(json as Map<String, dynamic>).toModel(),
  );
  @override
  Future<void> saveCharacter(CharacterModel value) =>
      _write(_detail(value.id), jsonEncode(value.toStored()));
  @override
  Future<List<CharacterModel>> readFavorites() async =>
      await _read(_favorites, _items) ?? [];
  @override
  Future<void> saveFavorites(List<CharacterModel> values) =>
      _write(_favorites, jsonEncode(values.map((c) => c.toStored()).toList()));
}
