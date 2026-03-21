import 'package:flutter/material.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';

class PokemonCard extends StatelessWidget {
  final PokemonEntity pokemonEntity;

  const PokemonCard({
    super.key,
    required this.pokemonEntity
  });

  @override
  Widget build(BuildContext context) {
    return Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(pokemonEntity.imageUrl, height: 100, width: 100),
              const SizedBox(height: 8),
              Text(pokemonEntity.name.toUpperCase(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        );

  }
}