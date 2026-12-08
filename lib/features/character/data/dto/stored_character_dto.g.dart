// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_character_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCharacterDto _$StoredCharacterDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredCharacterDto', json, ($checkedConvert) {
      final val = StoredCharacterDto(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$StoredCharacterStatusEnumMap, v),
        ),
        species: $checkedConvert('species', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        gender: $checkedConvert(
          'gender',
          (v) => $enumDecode(_$StoredCharacterGenderEnumMap, v),
        ),
        originId: $checkedConvert('originId', (v) => (v as num?)?.toInt()),
        originName: $checkedConvert('originName', (v) => v as String),
        locationId: $checkedConvert('locationId', (v) => (v as num?)?.toInt()),
        locationName: $checkedConvert('locationName', (v) => v as String),
        image: $checkedConvert('image', (v) => v as String),
        episodeIds: $checkedConvert(
          'episodeIds',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        created: $checkedConvert('created', (v) => DateTime.parse(v as String)),
      );
      return val;
    });

Map<String, dynamic> _$StoredCharacterDtoToJson(StoredCharacterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': _$StoredCharacterStatusEnumMap[instance.status]!,
      'species': instance.species,
      'type': instance.type,
      'gender': _$StoredCharacterGenderEnumMap[instance.gender]!,
      'originId': instance.originId,
      'originName': instance.originName,
      'locationId': instance.locationId,
      'locationName': instance.locationName,
      'image': instance.image,
      'episodeIds': instance.episodeIds,
      'created': instance.created.toIso8601String(),
    };

const _$StoredCharacterStatusEnumMap = {
  StoredCharacterStatus.alive: 'alive',
  StoredCharacterStatus.dead: 'dead',
  StoredCharacterStatus.unknown: 'unknown',
};

const _$StoredCharacterGenderEnumMap = {
  StoredCharacterGender.female: 'female',
  StoredCharacterGender.male: 'male',
  StoredCharacterGender.genderless: 'genderless',
  StoredCharacterGender.unknown: 'unknown',
};
