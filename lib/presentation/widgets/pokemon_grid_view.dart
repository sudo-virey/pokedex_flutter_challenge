import 'package:flutter/material.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/pokemon_card.dart';

class PokemonGridView extends StatelessWidget {
  final int crossAxisCount;
  final List<PokemonEntity> pokemonList;


  const PokemonGridView({super.key, required this.crossAxisCount, required this.pokemonList});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: pokemonList.length,
                itemBuilder: (context, index) => PokemonCard(pokemonEntity: pokemonList[index]),
              );
  }
}