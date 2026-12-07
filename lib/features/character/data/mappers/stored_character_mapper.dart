import '../dto/stored_character_dto.dart';
import '../../domain/character_model.dart';

extension StoreCharacter on CharacterModel {
  StoredCharacterDto toStored() => StoredCharacterDto(
    id: id,
    name: name,
    status: StoredCharacterStatus.values.byName(status.name),
    species: species,
    type: type,
    gender: StoredCharacterGender.values.byName(gender.name),
    originId: origin.id,
    originName: origin.name,
    locationId: location.id,
    locationName: location.name,
    image: image,
    episodeIds: episodeIds,
    created: created,
  );
}

extension RestoreCharacter on StoredCharacterDto {
  CharacterModel toModel() => CharacterModel(
    id: id,
    name: name,
    status: CharacterStatus.values.byName(status.name),
    species: species,
    type: type,
    gender: CharacterGender.values.byName(gender.name),
    image: image,
    episodeIds: episodeIds,
    created: created,
    origin: LocationRefModel(id: originId, name: originName),
    location: LocationRefModel(id: locationId, name: locationName),
  );
}
