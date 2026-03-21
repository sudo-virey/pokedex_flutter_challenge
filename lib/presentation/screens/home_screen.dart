import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/pokemon/pokemon_bloc.dart';
import '../bloc/pokemon/pokemon_event.dart'; // Importante para el botón de reintentar
import '../bloc/pokemon/pokemon_state.dart';
import '../widgets/pokemon_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokedex'), centerTitle: true),
      body: BlocBuilder<PokemonBloc, PokemonState>(
        builder: (context, state) {
          // 1. Manejo de Carga e Initial
          if (state is PokemonInitial || state is PokemonLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Estado Exitoso
          if (state is PokemonLoaded) {
            return GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: state.pokemonList.length,
              itemBuilder: (context, index) {
                final pokemon = state.pokemonList[index];
                return PokemonCard(pokemonEntity: pokemon);
              },
            );
          }

          if (state is PokemonError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // La imagen del Pokémon confundido
                  Image.asset(
                    'assets/images/confused_psyduck.png',
                    height: 250,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '¡Oops!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Text(
                    'Vuelve a lanzar la Pokébola',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),

                  const SizedBox(height: 40),

                  // BOTÓN POKÉBOLA
                  GestureDetector(
                    onTap: () => context.read<PokemonBloc>().add(
                      const FetchPokemonList(),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Cuerpo de la Pokébola (Rojo y Blanco)
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 5),
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.5, 0.5],
                              colors: [Color(0xFFFB1B1B), Colors.white],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(2),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                        ),
                        // Línea negra central
                        Container(width: 100, height: 5, color: Colors.black),
                        // Botón blanco central
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 4),
                          ),
                          child: const Icon(
                            Icons.refresh,
                            size: 15,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
