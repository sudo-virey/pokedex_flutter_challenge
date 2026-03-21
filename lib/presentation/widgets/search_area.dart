import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_event.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_state.dart';
import 'package:pokedex_flutter_challenge/presentation/screens/home_screen.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/sort_option.dart';

class SearchArea extends StatelessWidget {
  const SearchArea({super.key});

  void _showSortDialog(BuildContext context, String currentSort) {
    final pokemonBloc = context.read<PokemonBloc>();

    showDialog(
      context: context,
      barrierColor: Colors.black26,
      builder: (dialogContext) {
        return BlocProvider.value(
          value: pokemonBloc,
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 130, right: 20),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: 180,
                  decoration: BoxDecoration(
                    color: HomeScreen.pokedexRed,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          'Sort by:',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            SortOption(
                              label: 'Number',
                              isSelected: currentSort == 'id',
                              onTap: () {
                                pokemonBloc.add(const SortPokemonEvent('id'));
                                Navigator.pop(dialogContext);
                              },
                            ),
                            SortOption(
                              label: 'Name',
                              isSelected: currentSort == 'name',
                              onTap: () {
                                pokemonBloc.add(const SortPokemonEvent('name'));
                                Navigator.pop(dialogContext);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search, color: HomeScreen.pokedexRed, size: 20),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // BlocBuilder para cambiar el icono del botón dinámicamente
        BlocBuilder<PokemonBloc, PokemonState>(
          buildWhen: (previous, current) => current is PokemonLoaded,
          builder: (context, state) {
            // Valor por defecto
            String currentSort = 'id';
            if (state is PokemonLoaded) {
              currentSort = state.sortBy;
            }

            return GestureDetector(
              onTap: () => _showSortDialog(context, currentSort),
              child: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    currentSort == 'id' ? '#' : 'A',
                    style: const TextStyle(
                      color: HomeScreen.pokedexRed,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}