import 'package:equatable/equatable.dart';

class PokemonEntity extends Equatable {
  final int id;
  final String name;
  final String imageUrl;
  final List<String>? types;     // Ej: ["grass", "poison"]
  final int? weight;             // Ej: 69 (se divide entre 10 en UI para kg)
  final int? height;             // Ej: 7 (se divide entre 10 en UI para metros)
  final Map<String, int>? stats; // Ej: {"hp": 45, "attack": 49}
  final List<String>? moves;     // Ej: ["chlorophyll", "overgrow"]
  final List<String>? spriteUrls; // Ej: ["https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png", ...]
  final String? description; // Descripción del Pokémon (opcional, se puede cargar al detalle)

  const PokemonEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.types,
    this.weight,
    this.height,
    this.stats,
    this.moves,
    this.spriteUrls,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, imageUrl, types, weight, height, stats, moves, spriteUrls, description];
}