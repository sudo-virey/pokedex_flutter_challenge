import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/pokedex_error_view.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/pokemon_grid_view.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/search_area.dart';
import '../bloc/pokemon/pokemon_bloc.dart';
import '../bloc/pokemon/pokemon_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const pokedexRed = Color(0xFFDC0A2D);

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;
    final headerHeight = topInset + 110;
    return Scaffold(
      backgroundColor: pokedexRed,
      body: Stack(
        children: [
          Positioned(
            top: topInset + 12,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.catching_pokemon,
                        color: Colors.white,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Pokédex',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const SearchArea(),
                ],
              ),
            ),
          ),
          Positioned(
            top: headerHeight,
            left: 8,
            right: 8,
            bottom: 10,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: BlocBuilder<PokemonBloc, PokemonState>(
                builder: (context, state) {
                  if (state is PokemonLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is PokemonLoaded) {
                    final screenWidth = MediaQuery.of(context).size.width;
                    int crossAxisCount = (screenWidth / 160).floor().clamp(
                      2,
                      6,
                    );

                    return PokemonGridView(
                      crossAxisCount: crossAxisCount,
                      pokemonList: state.pokemonList,
                    );
                  }
                  if (state is PokemonError) {
                    return PokedexErrorView(message: state.message);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
