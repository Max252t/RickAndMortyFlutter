import 'dart:convert';

import '../dto/stored_character_dto.dart';
import '../dto/stored_character_page_dto.dart';
import 'character_storage.dart';

abstract interface class ILocalCharacterDataSource {
  Future<StoredCharacterPageDto?> readPage(String query, int page);
  Future<void> savePage(String query, int page, StoredCharacterPageDto value);
  Future<StoredCharacterDto?> readCharacter(int id);
  Future<void> saveCharacter(StoredCharacterDto value);
  Future<List<StoredCharacterDto>> readFavorites();
  Future<void> saveFavorites(List<StoredCharacterDto> values);
}

class LocalCharacterDataSource implements ILocalCharacterDataSource {
  final _storage = CharacterStorage();
  static const _favorites = 'characters.favorites';
  static String _page(String query, int page) => 'characters.page.$page.$query';
  static String _detail(int id) => 'characters.detail.$id';

  Future<T?> _read<T>(String key, T Function(Object?) decode) async {
    try {
      final value = await _storage.read(key);
      return value == null ? null : decode(jsonDecode(value));
    } catch (_) {
      return null;
    }
  }

  List<StoredCharacterDto> _items(Object? values) => [
    for (final item in values as List<Object?>)
      StoredCharacterDto.fromJson(item as Map<String, dynamic>),
  ];

  @override
  Future<StoredCharacterPageDto?> readPage(String query, int page) =>
      _read(_page(query, page), (value) {
        final json = value as Map<String, Object?>;
        return StoredCharacterPageDto(
          items: _items(json['items']),
          hasMore: json['hasMore'] as bool,
        );
      });

  @override
  Future<void> savePage(String query, int page, StoredCharacterPageDto value) =>
      _storage.write(
        _page(query, page),
        jsonEncode({'items': value.items, 'hasMore': value.hasMore}),
      );

  @override
  Future<StoredCharacterDto?> readCharacter(int id) => _read(
    _detail(id),
    (json) => StoredCharacterDto.fromJson(json as Map<String, dynamic>),
  );

  @override
  Future<void> saveCharacter(StoredCharacterDto value) =>
      _storage.write(_detail(value.id), jsonEncode(value));

  @override
  Future<List<StoredCharacterDto>> readFavorites() async =>
      await _read(_favorites, _items) ?? [];

  @override
  Future<void> saveFavorites(List<StoredCharacterDto> values) =>
      _storage.write(_favorites, jsonEncode(values));
}
