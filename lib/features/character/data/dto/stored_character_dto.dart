import 'package:json_annotation/json_annotation.dart';

part 'stored_character_dto.g.dart';

@JsonSerializable(createToJson: true)
class StoredCharacterDto {
  const StoredCharacterDto({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.originId,
    required this.originName,
    required this.locationId,
    required this.locationName,
    required this.image,
    required this.episodeIds,
    required this.created,
  });
  final int id;
  final String name;
  final StoredCharacterStatus status;
  final String species;
  final String type;
  final StoredCharacterGender gender;
  final int? originId;
  final String originName;
  final int? locationId;
  final String locationName;
  final String image;
  final List<int> episodeIds;
  final DateTime created;
  factory StoredCharacterDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCharacterDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredCharacterDtoToJson(this);
}

enum StoredCharacterStatus { alive, dead, unknown }

enum StoredCharacterGender { female, male, genderless, unknown }
