import 'stored_character_dto.dart';

final class StoredCharacterPageDto {
  const StoredCharacterPageDto({required this.items, required this.hasMore});

  final List<StoredCharacterDto> items;
  final bool hasMore;
}
