import '../dto/stored_character_dto.dart';
import '../../domain/character_model.dart';

extension StoreCharacter on CharacterModel {
  StoredCharacterDto toStored() => StoredCharacterDto(
    id: id,
    name: name,
    status: status,
    species: species,
    type: type,
    gender: gender,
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
    status: status,
    species: species,
    type: type,
    gender: gender,
    image: image,
    episodeIds: episodeIds,
    created: created,
    origin: LocationRefModel(id: originId, name: originName),
    location: LocationRefModel(id: locationId, name: locationName),
  );
}
