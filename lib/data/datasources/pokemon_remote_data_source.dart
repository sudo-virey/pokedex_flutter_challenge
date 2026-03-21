import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

abstract class PokemonRemoteDataSource {
  Future<List<PokemonModel>> getPokemonList(int offset, int limit);
  Future<PokemonModel> getPokemonDetail(int id);
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final http.Client client;

  PokemonRemoteDataSourceImpl({required this.client});

  @override
  Future<List<PokemonModel>> getPokemonList(int offset, int limit) async {
    final response = await client.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?offset=$offset&limit=$limit'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List results = data['results'];
      
      return results.map((json) => PokemonModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load pokemon'); 
    }
  }

  @override
  Future<PokemonModel> getPokemonDetail(int id) async {
    final responses = await Future.wait([
      client.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/$id')),
      client.get(Uri.parse('https://pokeapi.co/api/v2/pokemon-species/$id')),
    ]);

    final pokemonResponse = responses[0];
    final speciesResponse = responses[1];

    if (pokemonResponse.statusCode == 200 && speciesResponse.statusCode == 200) {
      final Map<String, dynamic> pokemonData = json.decode(pokemonResponse.body);
      final Map<String, dynamic> speciesData = json.decode(speciesResponse.body);

      String? description;
      if (speciesData['flavor_text_entries'] != null) {
        final List entries = speciesData['flavor_text_entries'];
        
        final entry = entries.firstWhere(
          (e) => e['language']['name'] == 'en', // Intenta en inglés primero
          orElse: () => entries.firstWhere(
            (e) => e['language']['name'] == 'es', // Respaldo en español
            orElse: () => null,
          ),
        );

        if (entry != null) {
          // se limpian los saltos de línea extraños
          description = entry['flavor_text'].replaceAll(RegExp(r'[\n\f\r]'), ' ');
        }
      }

      //se inyecta la descripción al JSON original
      pokemonData['description'] = description;

      return PokemonModel.fromJson(pokemonData);
    } else {
      throw Exception('Failed to load pokemon detail');
    }
  }
}