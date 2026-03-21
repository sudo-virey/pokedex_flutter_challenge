import '../../domain/entities/pokemon_entity.dart';

class PokemonModel extends PokemonEntity {
  const PokemonModel({
    required super.id,
    required super.name,
    required super.imageUrl,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final String url = json['url'];
    
    // Extraer el ID del Pokémon de la URL
    final String idStr = url.split('/').where((e) => e.isNotEmpty).last;
    final int id = int.parse(idStr);

    return PokemonModel(
      id: id,
      name: json['name'],
      // Construir la URL de la imagen utilizando el ID del Pokémon
      imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': 'https://pokeapi.co/api/v2/pokemon/$id/',
    };
  }
}