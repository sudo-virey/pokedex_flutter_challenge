import '../entities/pokemon_entity.dart';

abstract class PokemonRepository {
  // obtiene la lista de Pokémon con paginación
  Future<List<PokemonEntity>> getPokemonList({required int offset, required int limit});

  // obtiene el detalle de un Pokémon específico por su ID
  Future<PokemonEntity> getPokemonDetail({required int id});
}