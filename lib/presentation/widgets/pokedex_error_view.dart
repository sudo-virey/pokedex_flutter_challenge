import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_event.dart';

class PokedexErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final bool showImage;

  const PokedexErrorView({
    super.key,
    required this.message,
    this.onRetry,
    this.showImage = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showImage) ...[
            // La imagen del Pokémon confundido
            Image.asset('assets/images/confused_psyduck.png', height: 250),
            const SizedBox(height: 20),
          ],
          const Text(
            'Oops!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const Text(
            'Throw the Pokéball again',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),

          const SizedBox(height: 40),

          // BOTÓN POKÉBOLA
          GestureDetector(
            onTap:
                onRetry ??
                () => context.read<PokemonBloc>().add(const FetchPokemonList()),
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
}
