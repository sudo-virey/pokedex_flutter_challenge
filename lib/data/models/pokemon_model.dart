import '../../domain/entities/pokemon_entity.dart';

class PokemonModel extends PokemonEntity {
  const PokemonModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    super.types,
    super.weight,
    super.height,
    super.stats,
    super.moves,
    super.spriteUrls,
    super.description,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    int id;
    
    // Si viene de la lista inicial, extraemos el ID de la URL
    if (json.containsKey('url')) {
      final String url = json['url'];
      final parts = url.split('/').where((e) => e.isNotEmpty).toList();
      id = int.parse(parts.last);
    } else {
      // Si viene del endpoint de detalle, el ID ya viene directo
      id = json['id'];
    }

    // Mapeo seguro de Tipos
    List<String>? parsedTypes;
    if (json['types'] != null) {
      parsedTypes = (json['types'] as List).map((t) => t['type']['name'] as String).toList();
    }

    // Mapeo seguro de Stats
    Map<String, int>? parsedStats;
    if (json['stats'] != null) {
      parsedStats = {};
      for (var stat in json['stats']) {
        parsedStats[stat['stat']['name']] = stat['base_stat'];
      }
    }

    // Mapeo de Movimientos (Tomamos solo los primeros 2 para el UI)
    List<String>? parsedMoves;
    if (json['moves'] != null) {
      parsedMoves = (json['moves'] as List).take(2).map((m) => m['move']['name'] as String).toList();
    }

    List<String>? parsedSpriteUrls = [];
    if (json.containsKey('sprites')) {
      final spritesMap = json['sprites'];
      
      // 1. Buscamos en 'official-artwork' (La imagen principal ya la tenemos, buscamos la shiny)
      final officialArtwork = spritesMap['other']?['official-artwork'];
      if (officialArtwork != null && officialArtwork['front_shiny'] != null) {
        parsedSpriteUrls.add(officialArtwork['front_shiny']);
      }

      // 2. Buscamos en 'home' (Son renders 3D de alta calidad)
      final homeArtwork = spritesMap['other']?['home'];
      if (homeArtwork != null) {
        if (homeArtwork['front_default'] != null) {
          parsedSpriteUrls.add(homeArtwork['front_default']);
        }
        if (homeArtwork['front_shiny'] != null) {
          parsedSpriteUrls.add(homeArtwork['front_shiny']);
        }
      }
    }

    // Limpiar descripción de saltos de línea
    String? cleanedDescription;
    if (json['description'] != null) {
      cleanedDescription = (json['description'] as String)
          .replaceAll(RegExp(r'[\n\r\f]+'), ' ')
          .replaceAll(RegExp(r' +'), ' ')
          .trim();
    }

    return PokemonModel(
      id: id,
      name: json['name'],
      imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
      types: parsedTypes,
      weight: json['weight'],
      height: json['height'],
      stats: parsedStats,
      moves: parsedMoves,
      spriteUrls: parsedSpriteUrls,
      description: cleanedDescription,
    );
  }
}