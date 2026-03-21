import '../../domain/entities/pokemon_entity.dart';

class PokemonModel extends PokemonEntity {
  const PokemonModel({
    required super.id,
    required super.name,
    required super.imageUrl,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final String url = json['url'];
    // se extrae el ID de la URL: https://pokeapi.co/api/v2/pokemon/1/
    final parts = url.split('/').where((e) => e.isNotEmpty).toList();
    final int id = int.parse(parts.last);

    return PokemonModel(
      id: id,
      name: json['name'],
      imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
    );
  }
}